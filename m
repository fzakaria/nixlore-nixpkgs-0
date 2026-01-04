From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3.pkgs.paddle{ocr,x}: various improvements
Date: Sun, 04 Jan 2026 16:00:46 +0000
Message-ID: <475820.c3708206444@nixpkgs.nixlore.dev>
In-Reply-To: <475820@nixpkgs.nixlore.dev>
References: <475820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475820#issuecomment-3708206444
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is the purpose of adding premailer here?

Good question! It is needed in order to use paddleocr. In an imperative setup, if `paddlex[ocr]` is installed, it installs `premailer` too:

https://github.com/PaddlePaddle/PaddleX/blob/37f1ffdc1daae40bbc5e17141d064951be9796ed/setup.py#L169-L177
