From: "Annoiiyed" <Annoiiyed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openspec-reviewer: init at 1.0.1
Date: Wed, 14 Oct 2026 11:05:04 +0000
Message-ID: <570972.rc4269950708@nixpkgs.nixlore.dev>
In-Reply-To: <570972.rc4205380150@nixpkgs.nixlore.dev>
References: <570972@nixpkgs.nixlore.dev> <570972.rc4205380150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570972#discussion_r4269950708
X-GitHub-Login: Annoiiyed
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

Hi! Could this be merged? :)
