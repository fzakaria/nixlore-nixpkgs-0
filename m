From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-tpc: init 1.0.12
Date: Sat, 28 Mar 2026 12:45:22 +0000
Message-ID: <504341.rc3004794341@nixpkgs.nixlore.dev>
In-Reply-To: <504341.patch.4b86011d1750@nixpkgs.nixlore.dev>
References: <504341@nixpkgs.nixlore.dev> <504341.patch.4b86011d1750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504341#discussion_r3004794341
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-tpc/package.nix b/pkgs/by-name/go/go-tpc/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  meta = {
> +    description = "Toolbox to benchmark TPC workloads in Go";
> +    homepage = "https://github.com/pingcap/go-tpc";
> +    license = lib.licenses.asl20;
> +    mainProgram = "go-tpc";
> +    maintainers = with lib.maintainers; [ lks ];
> +  };
> +}

and close the paren
```suggestion
})
```
