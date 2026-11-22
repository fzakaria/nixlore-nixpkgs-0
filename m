From: "antoineco" <antoineco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-stack: don't override entire fixupPhase
Date: Sun, 22 Nov 2026 23:57:41 +0000
Message-ID: <591867.c7087957735@nixpkgs.nixlore.dev>
In-Reply-To: <591867@nixpkgs.nixlore.dev>
References: <591867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591867#issuecomment-7087957735
X-GitHub-Login: antoineco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While this works, we could avoid overriding buildGoModule's phases and instead exclude the [problematic package](https://github.com/github/gh-stack/tree/v0.3.0/scripts/test).

https://github.com/NixOS/nixpkgs/blob/61f7df79a79b4f686d22dba9e001aee1ceff860d/doc/languages-frameworks/go.section.md?plain=1#L174

edit: or the other way around, only include the main cmd

https://github.com/NixOS/nixpkgs/blob/61f7df79a79b4f686d22dba9e001aee1ceff860d/doc/languages-frameworks/go.section.md?plain=1#L158
