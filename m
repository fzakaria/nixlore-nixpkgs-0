From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kdePackages: add signon-plugin-oauth2, signon-ui, signond wrapper, nixos/signond module
Date: Thu, 07 May 2026 15:21:47 +0000
Message-ID: <517355.c4398441312@nixpkgs.nixlore.dev>
In-Reply-To: <517355@nixpkgs.nixlore.dev>
References: <517355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517355#issuecomment-4398441312
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(iunno why I was pinged, but I might as well chime in)

Lomiri and SailfishOS also use accounts-sso stuff. Given that the Lomiri Qt6 porting board includes tickets for porting accounts-sso software to Qt6 / CMake upstream, I doubt that porting off of that stack is currently being considered / worked on.

I have *really* low time & desire to get this stuff actually working properly though, as it doesn't really come up in my desktop usage (#340391), so I wouldn't be able to review & test this (or even know if it would affect the Lomiri desktop)…

---

> I did use Claude to help write the PR description (Is there a policy on AI use in nixpkgs?)

An initial one is currently being worked out: #514587
