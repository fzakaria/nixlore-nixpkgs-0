From: "willfish" <willfish@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] variety: install missing desktop file
Date: Mon, 02 Feb 2026 17:54:10 +0000
Message-ID: <486304.c3836770549@nixpkgs.nixlore.dev>
In-Reply-To: <486304@nixpkgs.nixlore.dev>
References: <486304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486304#issuecomment-3836770549
X-GitHub-Login: willfish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch, thanks. I've added the scalable SVG icon installation in 006b8ea7accb. The output now has both files:

```
$out/share/applications/variety.desktop
$out/share/icons/hicolor/scalable/apps/variety.svg
```
