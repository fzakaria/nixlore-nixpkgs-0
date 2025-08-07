From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: Pomotroid
Date: Thu, 07 Aug 2025 11:29:50 +0000
Message-ID: <431591.c3163688414@nixpkgs.nixlore.dev>
In-Reply-To: <431591@nixpkgs.nixlore.dev>
References: <431591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431591#issuecomment-3163688414
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*Why does everything with a GUI have to be an electron app...*

This app is using Electron v11 which is very very out of date.
Sure, we could use our own latest electron like with many other apps, but still.

Upstream seems to be mostly dead, last update 5 years ago (maybe because the app is perfect as is, IDK).

---

Also, a heads up: package requests are not really "supported" anymore, because it encourages contributors, who don't really care about a package to try to package it.
We usually tell people who open the requests to try to package the app themselves. Though, in this case, this is an electron app, which is not trivial to package.
