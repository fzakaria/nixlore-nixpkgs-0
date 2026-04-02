From: "ysndr" <ysndr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mermaid-rs-renderer: init at 0.3.1
Date: Thu, 02 Apr 2026 15:38:31 +0000
Message-ID: <489092.rc3028827549@nixpkgs.nixlore.dev>
In-Reply-To: <489092.patch.0c2df7fab59d@nixpkgs.nixlore.dev>
References: <489092@nixpkgs.nixlore.dev> <489092.patch.0c2df7fab59d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489092#discussion_r3028827549
X-GitHub-Login: ysndr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mermaid-rs-renderer/package.nix b/pkgs/by-name/me/mermaid-rs-renderer/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  meta = {
> +    description = "A fast native Rust Mermaid diagram renderer. No browser required. 500-1000x faster than mermaid-cli";
> +    homepage = "https://github.com/1jehuang/mermaid-rs-renderer";
> +    changelog = "https://github.com/1jehuang/mermaid-rs-renderer/blob/${finalAttrs.src.rev}/CHANGELOG.md";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ kiara ];
> +    mainProgram = "mermaid-rs-renderer";

should be `mmdr` no?
