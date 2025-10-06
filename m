From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hledger-fmt: init at 0.3.1
Date: Mon, 06 Oct 2025 04:05:51 +0000
Message-ID: <448953.rc2404888394@nixpkgs.nixlore.dev>
In-Reply-To: <448953.patch.8537a9ae4965@nixpkgs.nixlore.dev>
References: <448953@nixpkgs.nixlore.dev> <448953.patch.8537a9ae4965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448953#discussion_r2404888394
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hl/hledger-fmt/package.nix b/pkgs/by-name/hl/hledger-fmt/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  postInstall = ''
> +    installManPage --name hledger-fmt.1 \
> +      "target/${stdenv.hostPlatform.rust.rustcTargetSpec}/assets/example.1"
> +  '';
> +
> +  meta = {
> +    description = "An opinionated hledger's journal files formatter";

```suggestion
    description = "Opinionated hledger's journal files formatter";
```
