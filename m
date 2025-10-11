From: "kimine" <kimine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fontconfig: fix allowBitmaps option
Date: Sat, 11 Oct 2025 01:32:15 +0000
Message-ID: <450484.c3392720107@nixpkgs.nixlore.dev>
In-Reply-To: <450484@nixpkgs.nixlore.dev>
References: <450484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450484#issuecomment-3392720107
X-GitHub-Login: kimine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm curious, could we do a bisection of nixpkgs to find the commit which introduced this issue?

due to #422662 after fontconfig upgraded
[Add bitmap-conf build option to choose default bitmap conf ](https://gitlab.freedesktop.org/fontconfig/fontconfig/-/commit/15cf5fb89701fd662231bc541e84696559fd26e0)
