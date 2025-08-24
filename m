From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] buildEnv: support fixed-point arguments
Date: Sun, 24 Aug 2025 04:21:53 +0000
Message-ID: <432957.c3217754410@nixpkgs.nixlore.dev>
In-Reply-To: <432957@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957#issuecomment-3217754410
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 432957 --package python3.buildEnv --package lua.buildEnv --package octave.buildEnv --package texlive.schemes`
Commit: `96447557740c410d0c1077f4e0043e5d169dbec3`

---
### `x86_64-linux`

  :x: 31 packages failed to build:

- octave.buildEnv
- texlive.schemes.texliveBasic
- texlive.schemes.texliveBasic.info (texlive.schemes.texliveBasic.info.info, texlive.schemes.texliveBasic.info.man)
- texlive.schemes.texliveBasic.man (texlive.schemes.texliveBasic.man.info, texlive.schemes.texliveBasic.man.man)
- texlive.schemes.texliveBookPub
- texlive.schemes.texliveBookPub.info (texlive.schemes.texliveBookPub.info.info, texlive.schemes.texliveBookPub.info.man)
- texlive.schemes.texliveBookPub.man (texlive.schemes.texliveBookPub.man.info, texlive.schemes.texliveBookPub.man.man)
- texlive.schemes.texliveConTeXt
- texlive.schemes.texliveConTeXt.info (texlive.schemes.texliveConTeXt.info.info, texlive.schemes.texliveConTeXt.info.man)
- texlive.schemes.texliveConTeXt.man (texlive.schemes.texliveConTeXt.man.info, texlive.schemes.texliveConTeXt.man.man)
- texlive.schemes.texliveFull
- texlive.schemes.texliveFull.info (texlive.schemes.texliveFull.info.info, texlive.schemes.texliveFull.info.man)
- texlive.schemes.texliveFull.man (texlive.schemes.texliveFull.man.info, texlive.schemes.texliveFull.man.man)
- texlive.schemes.texliveGUST
- texlive.schemes.texliveGUST.info (texlive.schemes.texliveGUST.info.info, texlive.schemes.texliveGUST.info.man)
- texlive.schemes.texliveGUST.man (texlive.schemes.texliveGUST.man.info, texlive.schemes.texliveGUST.man.man)
- texlive.schemes.texliveInfraOnly
- texlive.schemes.texliveInfraOnly.info (texlive.schemes.texliveInfraOnly.info.info, texlive.schemes.texliveInfraOnly.info.man)
- texlive.schemes.texliveInfraOnly.man (texlive.schemes.texliveInfraOnly.man.info, texlive.schemes.texliveInfraOnly.man.man)
- texlive.schemes.texliveMedium
- texlive.schemes.texliveMedium.info (texlive.schemes.texliveMedium.info.info, texlive.schemes.texliveMedium.info.man)
- texlive.schemes.texliveMedium.man (texlive.schemes.texliveMedium.man.info, texlive.schemes.texliveMedium.man.man)
- texlive.schemes.texliveMinimal
- texlive.schemes.texliveMinimal.info (texlive.schemes.texliveMinimal.info.info, texlive.schemes.texliveMinimal.info.man)
- texlive.schemes.texliveMinimal.man (texlive.schemes.texliveMinimal.man.info, texlive.schemes.texliveMinimal.man.man)
- texlive.schemes.texliveSmall
- texlive.schemes.texliveSmall.info (texlive.schemes.texliveSmall.info.info, texlive.schemes.texliveSmall.info.man)
- texlive.schemes.texliveSmall.man (texlive.schemes.texliveSmall.man.info, texlive.schemes.texliveSmall.man.man)
- texlive.schemes.texliveTeTeX
- texlive.schemes.texliveTeTeX.info (texlive.schemes.texliveTeTeX.info.info, texlive.schemes.texliveTeTeX.info.man)
- texlive.schemes.texliveTeTeX.man (texlive.schemes.texliveTeTeX.man.info, texlive.schemes.texliveTeTeX.man.man)

  :white_check_mark: 2 packages built:

- lua.buildEnv
- python3.buildEnv
