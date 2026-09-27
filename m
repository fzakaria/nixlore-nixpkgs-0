From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos-rebuild-ng: extract kernelVersion, nixosVersion and specialisation from nixos-version
Date: Sun, 27 Sep 2026 22:02:34 +0000
Message-ID: <567238.rc4117176109@nixpkgs.nixlore.dev>
In-Reply-To: <567238.patch.b19cbd07b1a6@nixpkgs.nixlore.dev>
References: <567238@nixpkgs.nixlore.dev> <567238.patch.b19cbd07b1a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567238#discussion_r4117176109
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/manpages/nixos-version.8 b/nixos/modules/installer/tools/manpages/nixos-version.8
> @@ -72,6 +72,20 @@ $ nixos-version --configuration-revision
> [...]
> +Show the kernel version, e.g.
> +.Bd -literal -offset indent
> +$ nixos-version --kernel-version
> +7.2.5
> +.Ed
> +.
> +.It Fl -specialisations
> +Show specialisations, separate by spaces, if available, e.g.

s/separate/separate**d**/

(Not my mother tongue, tho)
