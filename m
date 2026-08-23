From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kmscon: enforce that at least one monospace font exists
Date: Sun, 23 Aug 2026 09:34:21 +0000
Message-ID: <555476.c5385320922@nixpkgs.nixlore.dev>
In-Reply-To: <555476@nixpkgs.nixlore.dev>
References: <555476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555476#issuecomment-5385320922
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How? At least the default freetype renderer uses fc-match monospace which returned garbage on my headless machine. I am not sure if that is the result of a totally crooked fontconfig or just a result of that being the only font available for some reason I did not dig deeper. Maybe the pango renderer can fallback to the kernel inbuilt font, not sure.怎么做到的？至少默认的Freetype渲染器用的是fc-match monospace，但在我的无头机上却回传了垃圾。我不确定这是因为fontconfig本身完全歪了，还是因为那是唯一可用的字体，我没深入研究。也许 pango 渲染器可以退回到内核内置的字体，不太确定。

Set the font renderer to 8x16.
