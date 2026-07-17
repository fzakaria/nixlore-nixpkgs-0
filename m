From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plyx: init at 0.2.2
Date: Fri, 17 Jul 2026 16:36:39 +0000
Message-ID: <542872.rc3604707012@nixpkgs.nixlore.dev>
In-Reply-To: <542872.patch.17c2c5765c5c@nixpkgs.nixlore.dev>
References: <542872@nixpkgs.nixlore.dev> <542872.patch.17c2c5765c5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542872#discussion_r3604707012
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plyx/package.nix b/pkgs/by-name/pl/plyx/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +      --fish <($out/bin/plyx completions fish) \
> +      --zsh <($out/bin/plyx completions zsh)
> +  '';
> +
> +  __structuredAttrs = true;
> +
> +  meta = {
> +    description = "CLI helper for building Rust GUI application with ply.";

```suggestion
    description = "CLI helper for building Rust GUI application with ply";
```
