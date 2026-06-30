From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: onlyoffice-documentserver
Date: Tue, 30 Jun 2026 19:44:42 +0000
Message-ID: <536824.c4847336803@nixpkgs.nixlore.dev>
In-Reply-To: <536824@nixpkgs.nixlore.dev>
References: <536824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536824#issuecomment-4847336803
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I bisected the change and the first bad commit for 26.05 is [4b965d7](https://github.com/NixOS/nixpkgs/commit/4b965d7e22e3f82c9e9c77dd51bdd70679f0a904) .
> 
> So [#520553](https://github.com/NixOS/nixpkgs/pull/520553) and [#534248](https://github.com/NixOS/nixpkgs/pull/534248) are related.

Yes, spot on.
