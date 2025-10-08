From: "DADA30000" <DADA30000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ccls
Date: Wed, 08 Oct 2025 14:38:16 +0000
Message-ID: <449588.c3381869828@nixpkgs.nixlore.dev>
In-Reply-To: <449588@nixpkgs.nixlore.dev>
References: <449588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449588#issuecomment-3381869828
X-GitHub-Login: DADA30000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The latest released version of ccls is not compatible with clang >= 20. The patch to add support is [MaskRay/ccls@4331c89](https://github.com/MaskRay/ccls/commit/4331c8958698d42933bf4e132f8a7d61f3cedb8c).
> 
> [@DADA30000](https://github.com/DADA30000) can you try if overriding the `src` to the latest commit on master builds without overriding the llvm version and test whether that lsp works?

yep, builds fine with this
`ccls.overrideAttrs { src = fetchFromGitHub { owner = "MaskRay"; repo = "ccls"; rev = "5660367c771345b68c4ead4a4db2d4786985bf78"; sha256 = "sha256-R+5pL0orUdHtquqvJa4esNmc6ETbX8WK5oJlBCSG+uI="; }; }`
