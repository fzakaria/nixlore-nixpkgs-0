From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/92] vimPlugins.{BufOnly-vim, caw-vim, colorizer, Colour-Sampler-Pack, ...}: override license
Date: Wed, 20 May 2026 14:25:20 +0000
Message-ID: <522003.c4499376351@nixpkgs.nixlore.dev>
In-Reply-To: <522003@nixpkgs.nixlore.dev>
References: <522003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522003#issuecomment-4499376351
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * `clang_complete`, `csapprox`, `vim-dirdiff`, `vim-protobuf`: Looks like [`BSD-3-Clause`](https://spdx.org/licenses/BSD-3-Clause.html)?

[clang_complete](https://github.com/xavierd/clang_complete/blob/master/doc/clang_complete.txt) does have a bsd3 license but has part of code "which are covered by the LLVM license". I do know if that means it is covered by the LLVM exception or LLVM's license which is asl20 + LLVM exception.
[csapprox](https://github.com/godlygeek/csapprox/blob/master/plugin/CSApprox.vim) is really similar to bsd3, but does is worded different sometimes (ex: third clause). Does it still counts as bsd3?
You are correct about [vim-dirdiff](https://github.com/will133/vim-dirdiff/blob/master/doc/dirdiff.txt)
[vim-protobuf](https://github.com/uarun/vim-protobuf/blob/master/syntax/proto.vim) does have a bsd3 license. I only realize now the google copyright was for the protocole and not the plugin itself.
