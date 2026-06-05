From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch-rs: init at 0.1.7
Date: Fri, 05 Jun 2026 10:16:36 +0000
Message-ID: <426063.rc3361974796@nixpkgs.nixlore.dev>
In-Reply-To: <426063.patch.253c652a0132@nixpkgs.nixlore.dev>
References: <426063@nixpkgs.nixlore.dev> <426063.patch.253c652a0132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426063#discussion_r3361974796
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastfetch-rs/package.nix b/pkgs/by-name/fa/fastfetch-rs/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  doInstallCheck = true;
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "Fast system information tool written in Rust inspired by fastfetch.";

```suggestion
    description = "Fast system information tool written in Rust inspired by fastfetch";
```
