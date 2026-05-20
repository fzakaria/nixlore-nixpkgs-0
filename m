From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/92] vimPlugins.{BufOnly-vim, caw-vim, colorizer, Colour-Sampler-Pack, ...}: override license
Date: Wed, 20 May 2026 09:28:58 +0000
Message-ID: <522003.c4496743244@nixpkgs.nixlore.dev>
In-Reply-To: <522003@nixpkgs.nixlore.dev>
References: <522003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522003#issuecomment-4496743244
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * `vim-addon-async`: My interpretation of "license: same as Vim .c code" is that it's licensed under the same license the Vim's C source code is using, which is [`Vim`](https://spdx.org/licenses/Vim.html)
> 
>     * `vim-watchdogs`: "You may use and distribute this software under the same terms as Perl itself." should meant that it's licensed under the same license as Perl, which is [`Artistic-1.0`](https://spdx.org/licenses/Artistic-1.0.html) (as defined in Nixpkgs)
> 
>     * `ncm2-ultisnips`, `last256`: Looks like [`MIT`](https://spdx.org/licenses/MIT.html)?
> 
>     * `clang_complete`, `csapprox`, `vim-dirdiff`, `vim-protobuf`: Looks like [`BSD-3-Clause`](https://spdx.org/licenses/BSD-3-Clause.html)?

Thanks. I was checking them at the same time.

clang_complete does seem to be a bsd-3-clause but it also says it uses the llvm-exception. But this exception is normally used [only with asl20](https://spdx.org/licenses/LLVM-exception.html)
csapprox has a different wording.
My problem with vim-addon-sync is that I didn't understand the ".c" part. But you are right.

thanks for the help
