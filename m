From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] euro-office-desktopeditors: init at 9.3.1-dev.1
Date: Mon, 29 Jun 2026 14:59:53 +0000
Message-ID: <536503.c4833962873@nixpkgs.nixlore.dev>
In-Reply-To: <536503@nixpkgs.nixlore.dev>
References: <536503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536503#issuecomment-4833962873
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> undefined symbol: XXXXXX, version GLIBC_2.2.5

@onny Such errors usually occur when the binaries were built on a too-new glibc. However, yours mentions 2.2.5, which soulds like a too-old one.
I don't know if glibc (or nixpkgs) disabled some backwards compat that far back.

Check out https://developers.redhat.com/blog/2019/08/01/how-the-gnu-c-library-handles-backward-compatibility# to look at the actual symbols.
