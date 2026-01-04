From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3.pkgs.paddle{ocr,x}: various improvements
Date: Sun, 04 Jan 2026 18:01:27 +0000
Message-ID: <475820.c3708295674@nixpkgs.nixlore.dev>
In-Reply-To: <475820@nixpkgs.nixlore.dev>
References: <475820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475820#issuecomment-3708295674
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well surprisingly you are right - although the `premailer` dependency appears in that [upstream OCR list](https://github.com/PaddlePaddle/PaddleX/blob/37f1ffdc1daae40bbc5e17141d064951be9796ed/setup.py#L169-L177), in my development environment it wasn't needed. So I removed it. Thanks for the link.
