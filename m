From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/writefreely: add support for email smtp password + minor fixes
Date: Fri, 12 Dec 2025 08:00:51 +0000
Message-ID: <458481.c3645359341@nixpkgs.nixlore.dev>
In-Reply-To: <458481@nixpkgs.nixlore.dev>
References: <458481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458481#issuecomment-3645359341
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I’ve never tried to overlay or whatever a nixos module, how could I do so ? Do you have any pointer for me ?

I just rebased this PR on top of latest `nixos-unstable`, so if you use that branch, then you can just switch your `nixpkgs` to `github:jbgi/nixpkgs?ref=writefreely-smtp`, or, if you use nixos-25.11, to [`github:jbgi/nixpkgs?ref=nixos-25.11-pr-458481` ](https://github.com/NixOS/nixpkgs/compare/nixos-25.11...jbgi:nixpkgs:nixos-25.11-pr-458481?expand=1)
