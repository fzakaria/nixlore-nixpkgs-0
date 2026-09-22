From: "Curious-r" <Curious-r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rubyPackages.rbtrace: fix riscv64-linux build
Date: Tue, 22 Sep 2026 07:15:28 +0000
Message-ID: <565242.rc4069247176@nixpkgs.nixlore.dev>
In-Reply-To: <565242.patch.479c2cf64fe0@nixpkgs.nixlore.dev>
References: <565242@nixpkgs.nixlore.dev> <565242.patch.479c2cf64fe0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565242#discussion_r4069247176
X-GitHub-Login: Curious-r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitlab/package.nix b/pkgs/by-name/gi/gitlab/package.nix
> @@ -23,6 +23,9 @@
>    rustc,
>    rustPlatform,
>  
> +  # gitlab-glaz
> +  protobuf,

```suggestion
  buildPackages,
```
