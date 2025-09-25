From: "fractal-l" <fractal-l@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-desktop: fix webkit render and crash
Date: Thu, 25 Sep 2025 18:41:35 +0000
Message-ID: <446114.c3335502048@nixpkgs.nixlore.dev>
In-Reply-To: <446114@nixpkgs.nixlore.dev>
References: <446114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446114#issuecomment-3335502048
X-GitHub-Login: fractal-l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Starting from the fact this is disabling hardware acceleration for everyone due to a bug in nvidia drivers, applying it to tdesktop only rather than to all webkitgtk users

This issue was noticed not only with nvidia, amd seems broken too ( @s0me1newithhand7s )

> ending with it uses AyuGram as the binary name in the telegram-desktop package.

whoops, ill fix it asap
