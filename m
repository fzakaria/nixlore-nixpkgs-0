From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graphest: init at 1.8.2-unstable-2026-01-21
Date: Sun, 25 Jan 2026 13:47:05 +0000
Message-ID: <444217.rc2725543388@nixpkgs.nixlore.dev>
In-Reply-To: <444217.patch.4822857ceea4@nixpkgs.nixlore.dev>
References: <444217@nixpkgs.nixlore.dev> <444217.patch.4822857ceea4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444217#discussion_r2725543388
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphest/package.nix b/pkgs/by-name/gr/graphest/package.nix
> @@ -0,0 +1,226 @@
> [...]
> +      "--skip"
> +      "graph_tests::examples::t_b0175d3b58ed46158ba72bbd85670fc9"
> +      "--skip"
> +      "graph_tests::examples::t_d2a0e9e88c41406a80a266d78f6dc7a5"
> +      "--skip"
> +      "graph_tests::implicit::t_7f25b9f2bd3746b3ae8f95a82921de2b"
> +      "--skip"
> +      "graph_tests::implicit::t_84a2738be35745da97a9b120c563b4b3"

Shows up nicer IMO:

```suggestion
      "--skip=graph_tests::examples::t_564aaa5e88a54895b1851a1f1e5ffa3c"
      "--skip=graph_tests::examples::t_8c9209237ba04e67a715382c7bcbf5e0"
      "--skip=graph_tests::examples::t_b0175d3b58ed46158ba72bbd85670fc9"
      "--skip=graph_tests::examples::t_d2a0e9e88c41406a80a266d78f6dc7a5"
      "--skip=graph_tests::implicit::t_7f25b9f2bd3746b3ae8f95a82921de2b"
      "--skip=graph_tests::implicit::t_84a2738be35745da97a9b120c563b4b3"
```
