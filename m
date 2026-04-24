From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ibm-plex: 1.1.0 -> 0-unstable-2026-02-12, refactor, add maintainer magicquark
Date: Fri, 24 Apr 2026 12:27:33 +0000
Message-ID: <505549.c4313134055@nixpkgs.nixlore.dev>
In-Reply-To: <505549@nixpkgs.nixlore.dev>
References: <505549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505549#issuecomment-4313134055
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While there is scope to also install the WebFonts that ibm-plex package, I have not pursued it as part of this PR.

It is a simple matter of
```
outputs = [ "out" "webfont" ];
```

As of https://github.com/NixOS/nixpkgs/pull/512780 we do export the webfont, so not continuing to do so would be a regression. :)
