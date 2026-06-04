From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/timesyncd: migrate to RFC 42-style settings
Date: Thu, 04 Jun 2026 14:44:52 +0000
Message-ID: <516318.rc3356826861@nixpkgs.nixlore.dev>
In-Reply-To: <516318.rc3356252940@nixpkgs.nixlore.dev>
References: <516318@nixpkgs.nixlore.dev> <516318.rc3356252940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516318#discussion_r3356826861
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-timesyncd.nix b/nixos/tests/systemd-timesyncd.nix
> @@ -0,0 +1,31 @@
> +{
> +  name = "systemd-timesyncd";

Added a commit for this myself.
