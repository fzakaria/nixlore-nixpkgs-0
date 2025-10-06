From: "dwoffinden" <dwoffinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hledger-fmt: init at 0.3.1
Date: Mon, 06 Oct 2025 21:11:47 +0000
Message-ID: <448953.rc2408601871@nixpkgs.nixlore.dev>
In-Reply-To: <448953.rc2404888128@nixpkgs.nixlore.dev>
References: <448953@nixpkgs.nixlore.dev> <448953.rc2404888128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448953#discussion_r2408601871
X-GitHub-Login: dwoffinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hl/hledger-fmt/package.nix b/pkgs/by-name/hl/hledger-fmt/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    installManPage --name hledger-fmt.1 \
> +      "target/${stdenv.hostPlatform.rust.rustcTargetSpec}/assets/example.1"
> +  '';
> +
> +  meta = {
> +    description = "An opinionated hledger's journal files formatter";
> +    homepage = "https://github.com/mondeja/hledger-fmt";
> +    changelog = "https://github.com/mondeja/hledger-fmt/blob/${src.rev}/CHANGELOG.md";

Yeah, looks good:

```
nix-repl> hledger-fmt.meta.changelog
"https://github.com/mondeja/hledger-fmt/blob/refs/tags/v0.3.0/CHANGELOG.md"
```
