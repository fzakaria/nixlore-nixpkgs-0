From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deja-vu: init at 0.18.0
Date: Sun, 23 Aug 2026 19:33:16 +0000
Message-ID: <555813.rc3839400966@nixpkgs.nixlore.dev>
In-Reply-To: <555813.patch.8c39a40b0ce6@nixpkgs.nixlore.dev>
References: <555813@nixpkgs.nixlore.dev> <555813.patch.8c39a40b0ce6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555813#discussion_r3839400966
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deja-vu/package.nix b/pkgs/by-name/de/deja-vu/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +      Indexing and search are local: BM25 over the transcripts, no model and no
> +      embeddings, and credentials are redacted as the index is built.
> +    '';
> +    homepage = "https://github.com/vshulcz/deja-vu";
> +    changelog = "https://github.com/vshulcz/deja-vu/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    maintainers = [ ];

Please add yourself.
