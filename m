From: "stefanboca" <stefanboca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vanilla-wiiu: init at 0-unstable-2026-09-03
Date: Wed, 16 Sep 2026 04:57:32 +0000
Message-ID: <560207.rc4022633154@nixpkgs.nixlore.dev>
In-Reply-To: <560207.patch.824042d1bbf7@nixpkgs.nixlore.dev>
References: <560207@nixpkgs.nixlore.dev> <560207.patch.824042d1bbf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560207#discussion_r4022633154
X-GitHub-Login: stefanboca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vanilla-wiiu/package.nix b/pkgs/by-name/va/vanilla-wiiu/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +    # namespace to match pname
> +    mv "$out/bin/vanilla" "$out/bin/vanilla-wiiu"
> +    mv "$out/bin/vanilla-pipe" "$out/bin/vanilla-wiiu-pipe"
> +    substituteInPlace "$out/share/applications/com.mattkc.vanilla.desktop" \
> +      --replace-fail "Exec=vanilla" "Exec=vanilla-wiiu"
> +
> +    # unsure whether these are dev artifacts or genuine required libraries. As far as I can tell, they're dev artifacts
> +    moveToOutput include "$dev"

`include` is automatically moved to the dev output
```suggestion
```
