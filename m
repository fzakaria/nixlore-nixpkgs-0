From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vllm: 0.16.0 -> 0.24.0
Date: Sat, 04 Jul 2026 15:12:56 +0000
Message-ID: <498040.c4882664855@nixpkgs.nixlore.dev>
In-Reply-To: <498040@nixpkgs.nixlore.dev>
References: <498040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498040#issuecomment-4882664855
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm testing on your branch as displayed in the nixpkgs-review output. The build should be pure so IDK how you are getting a successful build..

I'm running the following builds on 97406f489a7827bba9c81f807f4c3a245e0f2282 and both fail.

```sh
nix-build -A vllm
nix-build -A pkgsRocm.vllm
```

Please share how you are building this. But either way I think it will need to be made to build with standard attributes to ensure that it builds on Hydra.
