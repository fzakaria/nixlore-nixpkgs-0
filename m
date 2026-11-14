From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] merman-cli: init at 0.10.0
Date: Sat, 14 Nov 2026 12:14:03 +0000
Message-ID: <570822.rc4573463038@nixpkgs.nixlore.dev>
In-Reply-To: <570822.patch.2dd976f392e3@nixpkgs.nixlore.dev>
References: <570822@nixpkgs.nixlore.dev> <570822.patch.2dd976f392e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570822#discussion_r4573463038
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/merman-cli/package.nix b/pkgs/by-name/me/merman-cli/package.nix
> @@ -0,0 +1,127 @@
> [...]
> +      --prefix "$out" \
> +      --binary "$out/bin/merman-cli" \
> +      --contract-root "$PWD" \
> +      --completion-layout nix
> +    cmp LICENSE-APACHE "$out/share/doc/merman-cli/LICENSE-APACHE"
> +    cmp LICENSE-MIT "$out/share/doc/merman-cli/LICENSE-MIT"
> +    cmp THIRD_PARTY_NOTICES.md "$out/share/doc/merman-cli/THIRD_PARTY_NOTICES.md"
> +    diff -qr THIRD_PARTY_LICENSES "$out/share/doc/merman-cli/THIRD_PARTY_LICENSES"

```suggestion
```

Here you are just checking if the above `install` command has worked. I think we can trust in that.
