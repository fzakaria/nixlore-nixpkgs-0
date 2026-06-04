From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/timesyncd: migrate to RFC 42-style settings
Date: Thu, 04 Jun 2026 13:17:56 +0000
Message-ID: <516318.rc3356252940@nixpkgs.nixlore.dev>
In-Reply-To: <516318.patch.1460350c4cd3@nixpkgs.nixlore.dev>
References: <516318@nixpkgs.nixlore.dev> <516318.patch.1460350c4cd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516318#discussion_r3356252940
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-timesyncd.nix b/nixos/tests/systemd-timesyncd.nix
> @@ -0,0 +1,31 @@
> +{
> +  name = "systemd-timesyncd";

You need to change the name of systemd-timesyncd-nscd-dnssec.nix to somethign else as that currently hogs the "systemd-timesyncd" name.
