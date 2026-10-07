From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openspec-reviewer: init at 1.0.1
Date: Wed, 07 Oct 2026 09:41:43 +0000
Message-ID: <570972.rc4205380150@nixpkgs.nixlore.dev>
In-Reply-To: <570972.patch.360c00f14537@nixpkgs.nixlore.dev>
References: <570972@nixpkgs.nixlore.dev> <570972.patch.360c00f14537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570972#discussion_r4205380150
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openspec-reviewer/package.nix b/pkgs/by-name/op/openspec-reviewer/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  cargoHash = "sha256-kKQ+COtzHPqmH4v9dAnusjQ6FKecLTSjQTfvRcJVBCA=";
> +
> +  nativeCheckInputs = [ gitMinimal ];
> +
> +  preCheck = ''
> +    export HOME=$TMPDIR
> +  '';

use `writableTmpDirAsHomeHook`, please
