From: "CrumblyLiquid" <CrumblyLiquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: calibre (march)
Date: Sat, 25 Oct 2025 10:54:56 +0000
Message-ID: <452283.c3446555314@nixpkgs.nixlore.dev>
In-Reply-To: <452283@nixpkgs.nixlore.dev>
References: <452283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452283#issuecomment-3446555314
X-GitHub-Login: CrumblyLiquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on the error mentioning failing to find the Qt::GuiPrivate target I'm guessing that it's related to Qt 6.10 and maybe a simmilar issue to what MuseScore has right now (https://github.com/NixOS/nixpkgs/pull/454758)
