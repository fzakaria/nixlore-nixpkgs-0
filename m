From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lasuite-docs{,-frontend,-collaboration-server}: 4.1.0 -> 4.2.0
Date: Sun, 04 Jan 2026 16:50:41 +0000
Message-ID: <473649.rc2659791008@nixpkgs.nixlore.dev>
In-Reply-To: <473649.patch.61eb86f91033@nixpkgs.nixlore.dev>
References: <473649@nixpkgs.nixlore.dev> <473649.patch.61eb86f91033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473649#discussion_r2659791008
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lasuite-docs/package.nix b/pkgs/by-name/la/lasuite-docs/package.nix
> @@ -58,6 +58,8 @@ python.pkgs.buildPythonApplication rec {
>    patches = [
>      # Support configuration throught environment variables for SECURE_*
>      ./secure_settings.patch
> +    # Fix creation of unsafe C function in postgresql migrations
> +    ./postgresql_fix.patch

Is any of these patches upstreamable?
