From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qt6Packages: avoid using kdePackages
Date: Sat, 06 Jun 2026 17:54:39 +0000
Message-ID: <528151.c4639898084@nixpkgs.nixlore.dev>
In-Reply-To: <528151@nixpkgs.nixlore.dev>
References: <528151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528151#issuecomment-4639898084
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Practically most of those things should be moved to top-level, as they don't actually support being instantiated with different Qt versions.

I agree, what about all `kdePackages`? Should it be flatten into top-level packages? Eitherway, I think both or either of these actions can be done in a separate PR.
