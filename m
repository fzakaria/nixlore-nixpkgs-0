From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos: allow core modules to be evaluated more independently.
Date: Wed, 08 Apr 2026 13:58:47 +0000
Message-ID: <507676.c4206799675@nixpkgs.nixlore.dev>
In-Reply-To: <507676@nixpkgs.nixlore.dev>
References: <507676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507676#issuecomment-4206799675
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It may not always be clear whether modules are in an "a uses b" relation

There's also the distinct possibility of making a third module responsible for the integration/interaction of a and b.
