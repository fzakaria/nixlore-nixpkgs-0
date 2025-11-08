From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.prompt-toolkit: build from github, add maintainer
Date: Sat, 08 Nov 2025 20:01:28 +0000
Message-ID: <458904.c3506841738@nixpkgs.nixlore.dev>
In-Reply-To: <458904@nixpkgs.nixlore.dev>
References: <458904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458904#issuecomment-3506841738
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you actually build the package? For me it fails in `postPatch`. Also, `six` dependency is missing.

I think you're building an older version (pre-3.0.51). 
Per the changelog:
* Version 0.19 added [`Minimal jedi and six version in setup.py`](https://github.com/prompt-toolkit/python-prompt-toolkit/blob/8566f9b8c4b64364916f16163cd5738e78922ea5/CHANGELOG#L2260)` (2014)
* Version 3.0.51 [`[uses] pyproject.toml instead of setup.py`](https://github.com/prompt-toolkit/python-prompt-toolkit/blob/8566f9b8c4b64364916f16163cd5738e78922ea5/CHANGELOG#L24 
)` (2025-04-15)

I tested this version on x86_64-linux and aarch64-darwin.
