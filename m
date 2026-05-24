From: "james-conn" <james-conn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lensfun: update lens database
Date: Sun, 24 May 2026 07:44:13 +0000
Message-ID: <523491.c4527750577@nixpkgs.nixlore.dev>
In-Reply-To: <523491@nixpkgs.nixlore.dev>
References: <523491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523491#issuecomment-4527750577
X-GitHub-Login: james-conn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for taking a look at this (and apologies for the double-ping 😅)

> How would lensfundatabases ever be null?

I'm not sure what you mean by this, can you elaborate?  The `lensfunDatabases` argument is null by default, so it should be null most of the time.

https://github.com/james-conn/nixpkgs/blob/e7eac48805e5408c3229a944812817be8424513f/pkgs/by-name/le/lensfun/package.nix#L16
