From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] attyx: init at 0.2.47
Date: Mon, 23 Mar 2026 10:16:44 +0000
Message-ID: <495068.rc2974087478@nixpkgs.nixlore.dev>
In-Reply-To: <495068.patch.9feb2a0ed0eb@nixpkgs.nixlore.dev>
References: <495068@nixpkgs.nixlore.dev> <495068.patch.9feb2a0ed0eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495068#discussion_r2974087478
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/attyx/package.nix b/pkgs/by-name/at/attyx/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  zigBuildFlags = [
> +    "--system"
> +    "${finalAttrs.deps}"
> +  ];
> +
> +  meta = {
> +    description = "Fast GPU-accelerated terminal emulator built with Zig";
> +    homepage = "https://github.com/semos-labs/attyx";

```suggestion
    homepage = "https://github.com/semos-labs/attyx";
    changelog = "https://github.com/semos-labs/attyx/releases/tag/${finalAttrs.src.tag}";
```
