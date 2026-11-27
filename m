From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] keyguard: 2.3.4 -> 3.10.0
Date: Fri, 27 Nov 2026 15:15:08 +0000
Message-ID: <594072.rc4721040088@nixpkgs.nixlore.dev>
In-Reply-To: <594072.patch.2e6c93db5c66@nixpkgs.nixlore.dev>
References: <594072@nixpkgs.nixlore.dev> <594072.patch.2e6c93db5c66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594072#discussion_r4721040088
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keyguard/package.nix b/pkgs/by-name/ke/keyguard/package.nix
> @@ -1,64 +1,174 @@
> [...]
> +    inherit src version;
> +    cargoRoot = "util/crypto/rust";
> +    hash = "sha256-Xq8sPC9WL5RfLCTnvfdbr5JmqmBEB0tnal+Mfcpu7VA=";
> +  };
> +
> +  # Built line by line: an indented string literal would lose its leading
> +  # spaces (Nix strips the common indentation), and the block has to match the
> +  # upstream file exactly.

Smells like AI: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#use-of-llm-output-in-prose.
