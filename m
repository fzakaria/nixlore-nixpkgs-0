From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherlock: 0.15.0 -> 0.16.0
Date: Wed, 24 Dec 2025 01:29:30 +0000
Message-ID: <473575.rc2644559430@nixpkgs.nixlore.dev>
In-Reply-To: <473575.patch.8de57893bacf@nixpkgs.nixlore.dev>
References: <473575@nixpkgs.nixlore.dev> <473575.patch.8de57893bacf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473575#discussion_r2644559430
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/sherlock/package.nix b/pkgs/by-name/sh/sherlock/package.nix
> @@ -30,6 +30,7 @@ python3.pkgs.buildPythonApplication rec {
>    nativeBuildInputs = [ makeWrapper ];
>  
>    propagatedBuildInputs = with python3.pkgs; [
> +    rstr

Move this to `nativeCheckInputs` section since this is a requirement for tests.
