From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: fix cygwin build
Date: Fri, 02 Jan 2026 23:43:33 +0000
Message-ID: <476294.c3706483892@nixpkgs.nixlore.dev>
In-Reply-To: <476294@nixpkgs.nixlore.dev>
References: <476294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476294#issuecomment-3706483892
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you built/tested this on cygwin?

Yep.  It needs #468206, but then `pkgsCross.x86_64-cygwin.coreutils` should build.
