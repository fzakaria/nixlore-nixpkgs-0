From: "manuel-plavsic" <manuel-plavsic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modemmanager: 1.24.0 -> 1.25.95-dev
Date: Thu, 12 Feb 2026 20:49:47 +0000
Message-ID: <476425.c3893317130@nixpkgs.nixlore.dev>
In-Reply-To: <476425@nixpkgs.nixlore.dev>
References: <476425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476425#issuecomment-3893317130
X-GitHub-Login: manuel-plavsic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem is that gtk4 & friends do not successfully build.
> 
> Is it actually guaranteed that they're going to interoperate fine even though there's a version mismatch at run time?

@brianmay is right. If you use an overlay, so many packages will have to be compiled locally. I tested it too. Besides taking forever, many errors occurred in my case.

Add what @brianmay suggested here https://github.com/NixOS/nixpkgs/pull/486732 to your config and it should work just fine. This way, your DE will use v1.24.2 of `modemmanager` and the GTK stuff should not crumble. Don't overthink it, just try it ;)
