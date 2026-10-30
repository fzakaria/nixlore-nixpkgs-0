From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] multi-scrobbler: 0.16.5 -> 0.20.3, new maintainer
Date: Fri, 30 Oct 2026 16:46:36 +0000
Message-ID: <574753.rc4426126648@nixpkgs.nixlore.dev>
In-Reply-To: <574753.patch.86283bf50a14@nixpkgs.nixlore.dev>
References: <574753@nixpkgs.nixlore.dev> <574753.patch.86283bf50a14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574753#discussion_r4426126648
X-GitHub-Login: philocalyst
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

What happens if we just remove the calls? This is fairly verbose and I'm unfamiliar with awk
