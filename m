From: "no-mood" <no-mood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epic-games-launcher: init at 0.121.0
Date: Fri, 16 Oct 2026 11:25:58 +0000
Message-ID: <574139.c6214463998@nixpkgs.nixlore.dev>
In-Reply-To: <574139@nixpkgs.nixlore.dev>
References: <574139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574139#issuecomment-6214463998
X-GitHub-Login: no-mood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Try to use as much from nixpkgs as possible so that it stays relatively up to date.

Do you mean replacing the libraries bundled in the AppImage (WebKitGTK, libsoup, GTK, …) with the ones from nixpkgs, keeping only Epic's own binary and `libEOSSDK`?
