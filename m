From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.peft: 0.17.0 -> 0.17.1
Date: Sat, 30 Aug 2025 10:23:11 +0000
Message-ID: <438567.c3239172541@nixpkgs.nixlore.dev>
In-Reply-To: <438567@nixpkgs.nixlore.dev>
References: <438567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438567#issuecomment-3239172541
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 438567`
Commit: `fd5fe1ca4f6d32128527191c9849423e0070d648`

---
### `x86_64-linux`

  :x: 32 packages failed to build:

- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- python312Packages.argos-translate-files
- python312Packages.argos-translate-files.dist
- python312Packages.argostranslate
- python312Packages.argostranslate.dist
- python312Packages.libretranslate
- python312Packages.libretranslate.dist
- python312Packages.lm-eval
- python312Packages.lm-eval.dist
- python312Packages.peft
- python312Packages.peft.dist
- python312Packages.stanza
- python312Packages.stanza.dist
- python312Packages.translatehtml
- python312Packages.translatehtml.dist
- python312Packages.unsloth
- python312Packages.unsloth-zoo
- python312Packages.unsloth-zoo.dist
- python312Packages.unsloth.dist
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.argostranslate
- python313Packages.argostranslate.dist
- python313Packages.lm-eval
- python313Packages.lm-eval.dist
- python313Packages.peft
- python313Packages.peft.dist
- python313Packages.stanza
- python313Packages.stanza.dist
- python313Packages.translatehtml
- python313Packages.translatehtml.dist

---

The main issue is this:
```
       > Checking runtime dependencies for transformers-4.55.4-py3-none-any.whl
       >   - tokenizers<0.22,>=0.21 not satisfied by version 0.22.0
```
