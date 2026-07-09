From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aeron: 1.49.0 -> 1.50.2
Date: Thu, 09 Jul 2026 14:46:42 +0000
Message-ID: <495749.rc3552524262@nixpkgs.nixlore.dev>
In-Reply-To: <495749@nixpkgs.nixlore.dev>
References: <495749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495749#discussion_r3552524262
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aeron/package.nix b/pkgs/by-name/ae/aeron/package.nix
> @@ -2,15 +2,29 @@
> [...]
> +  aeronSamples_1_50_2 = fetchMavenArtifact {
> +    inherit groupId;
> +    version = "1.50.2";
> +    artifactId = "aeron-samples";
> +    hash = "sha256-mn07b6P8HcNuwRUcbzfXkCpP/7cPChZJVx5VbyT5xrw=";
> +  };
> +
>    aeronAll_1_49_0 = fetchMavenArtifact {

Why are these old versions kept around? I don't think they're usable outside of this file.
