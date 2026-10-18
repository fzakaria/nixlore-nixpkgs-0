From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-doc2readme: init at 0.7.3
Date: Sun, 18 Oct 2026 22:37:40 +0000
Message-ID: <431108.rc4309064896@nixpkgs.nixlore.dev>
In-Reply-To: <431108.rc2481979080@nixpkgs.nixlore.dev>
References: <431108@nixpkgs.nixlore.dev> <431108.rc2481979080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431108#discussion_r4309064896
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-doc2readme/package.nix b/pkgs/by-name/ca/cargo-doc2readme/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    description = "Create a readme file containing the rustdoc comments from your code";
> +    longDescription = ''
> +      `cargo doc2readme` is a cargo subcommand to create a readme file
> +      to display on Codeberg, GitHub or crates.io, containing the
> +      rustdoc comments from your code.
> +    '';
> +    homepage = "https://codeberg.org/msrd0/cargo-doc2readme";
> +    changelog = "https://codeberg.org/msrd0/cargo-doc2readme/releases/tag/${finalAttrs.src.tag}";

Updates for this topic https://github.com/NixOS/nixpkgs/pull/567956#discussion_r4181627916

Thanks for applying the suggestion.
However, the situation has changed, and either way works now. Your original approach might even be better, so please feel free to choose whichever you prefer. I don't have a strong preference here.
