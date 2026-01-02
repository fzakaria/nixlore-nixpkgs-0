From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnumake: fix build on cygwin
Date: Fri, 02 Jan 2026 23:40:55 +0000
Message-ID: <476284.c3706481509@nixpkgs.nixlore.dev>
In-Reply-To: <476284@nixpkgs.nixlore.dev>
References: <476284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476284#issuecomment-3706481509
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you built/tested this on cygwin?

Yep, it also needs #476288, but then `pkgsCross.x86_64-cygwin.gnumake` will build.
