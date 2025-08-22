From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edk2: 202505 -> 202508
Date: Fri, 22 Aug 2025 13:56:31 +0000
Message-ID: <435889.c3214471009@nixpkgs.nixlore.dev>
In-Reply-To: <435889@nixpkgs.nixlore.dev>
References: <435889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435889#issuecomment-3214471009
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Do we still need `fix-cross-compilation-antlr-dlg.patch` ? If so, it'll need to be updated as it's failing to apply now. Mind updating?

```
       > applying patch /nix/store/ibzhl9qgac5n2gkd36zc28wgq33alj54-0021-Tweak-the-tools_def-to-support-cross-compiling.patch
       > patching file BaseTools/Conf/tools_def.template
       > Hunk #1 succeeded at 1498 (offset -801 lines).
       > Hunk #2 succeeded at 1530 (offset -801 lines).
       > applying patch /nix/store/67n6xvsyjzzx37cm3gna57ihmg0xqj8f-fix-cross-compilation-antlr-dlg.patch
       > patching file BaseTools/Source/C/VfrCompile/GNUmakefile
       > Hunk #2 FAILED at 58.
       > 1 out of 2 hunks FAILED -- saving rejects to file BaseTools/Source/C/VfrCompile/GNUmakefile.rej
```
