From: "RustyNova016" <RustyNova016@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] multi-scrobbler: 0.16.5 -> 0.20.3, new maintainer
Date: Wed, 04 Nov 2026 12:02:23 +0000
Message-ID: <574753.rc4467177832@nixpkgs.nixlore.dev>
In-Reply-To: <574753.rc4426126648@nixpkgs.nixlore.dev>
References: <574753@nixpkgs.nixlore.dev> <574753.rc4426126648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574753#discussion_r4467177832
X-GitHub-Login: RustyNova016
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multi-scrobbler/package.nix b/pkgs/by-name/mu/multi-scrobbler/package.nix
> @@ -2,44 +2,92 @@
> [...]
> +          next
> +        }
> +        next
> +      }
> +      { print }
> +    ' "$config" > "$tmpConfig"
> +
> +    if ! grep -q "@bony_chops/docusaurus-og" "$config" || grep -q "@bony_chops/docusaurus-og" "$tmpConfig"; then

New docs don't need the post patch code so it got removed
