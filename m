From: "Nikita-003002" <Nikita-003002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aeron: 1.49.0 -> 1.50.2
Date: Thu, 09 Jul 2026 15:50:46 +0000
Message-ID: <495749.rc3552986048@nixpkgs.nixlore.dev>
In-Reply-To: <495749.rc3552524262@nixpkgs.nixlore.dev>
References: <495749@nixpkgs.nixlore.dev> <495749.rc3552524262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495749#discussion_r3552986048
X-GitHub-Login: Nikita-003002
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

My bad, I saw the old versions in the original file and assumed they were being kept there on purpose for tracking.

Since they're just dead code, I'll clean them all out and force-push a clean version for 1.50.2 right away.
