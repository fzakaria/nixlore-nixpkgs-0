From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helix: build offline documentation
Date: Tue, 04 Nov 2025 13:55:12 +0000
Message-ID: <458103.c3486126457@nixpkgs.nixlore.dev>
In-Reply-To: <458103@nixpkgs.nixlore.dev>
References: <458103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458103#issuecomment-3486126457
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why do you need web server, if you can use these html files directly?

```
$BROWSER ~/.nix-profile/share/doc/helix-*/index.html
```

And this is not silly, this is how documentation is bundled by [other distributions](https://packages.debian.org/sid/all/ncurses-doc/filelist). Debian Developer Emeritus here.
