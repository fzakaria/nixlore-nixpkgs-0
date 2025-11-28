From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pillow-heif: 1.1.0 -> 1.1.1
Date: Fri, 28 Nov 2025 00:31:31 +0000
Message-ID: <465549.c3587584432@nixpkgs.nixlore.dev>
In-Reply-To: <465549@nixpkgs.nixlore.dev>
References: <465549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465549#issuecomment-3587584432
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Build Failures
### New Breakage
None
### Random Build Failure (fixed after rebuild)
- python312Packages.torchrl
- python312Packages.brax
- python312Packages.ax-platform
### Old Breakage
- python31{2,3}Packages.gradio
  - pillow<12.0,>=8.0 not satisfied by version 12.0.0
  - https://github.com/NixOS/nixpkgs/issues/445159
  - https://github.com/NixOS/nixpkgs/pull/446537
- python31{2,3}Packages.aggdraw
  - TypeError: Cannot handle this data type: (1, 1, 3), <f8
  - https://github.com/NixOS/nixpkgs/issues/464244
### Broken Dependency
- rembg
  - python313Packages.gradio
- hydrus
  - python313Packages.psd-tools
- python31{2,3}Packages.psd-tools
  - python31{2,3}Packages.aggdraw
- python31{2,3}Packages.smolagents
  - python31{2,3}Packages.gradio
- python31{2,3}Packages.txtai
  - python31{2,3}Packages.gradio
