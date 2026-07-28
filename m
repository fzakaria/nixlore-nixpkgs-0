From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.ariadne: fix build
Date: Tue, 28 Jul 2026 17:15:53 +0000
Message-ID: <546585.c5107383690@nixpkgs.nixlore.dev>
In-Reply-To: <546585@nixpkgs.nixlore.dev>
References: <546585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546585#issuecomment-5107383690
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samuela 

```
       > Running phase: pythonMetadataCheckPhase
       > Executing pythonMetadataCheckPhase
       > The 'ariadne' derivation has version '1.0.1' but .dist-info/METADATA specifies version '0.0.1.dev0'.
       > This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
       > Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation's version.
