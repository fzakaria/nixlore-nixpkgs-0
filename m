From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.native-sparse-attention-pytorch: init at 0.2.3
Date: Fri, 28 Aug 2026 00:50:33 +0000
Message-ID: <536962.rc3877005288@nixpkgs.nixlore.dev>
In-Reply-To: <536962.patch.9a82ffe0baf2@nixpkgs.nixlore.dev>
References: <536962@nixpkgs.nixlore.dev> <536962.patch.9a82ffe0baf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536962#discussion_r3877005288
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/native-sparse-attention-pytorch/default.nix b/pkgs/development/python-modules/native-sparse-attention-pytorch/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +
> +  enabledTestPaths = [ "tests/" ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Native Sparse Attention";
> +    homepage = "https://pypi.org/project/native-sparse-attention-pytorch";

```suggestion
    homepage = "https://github.com/lucidrains/native-sparse-attention-pytorch";
```
