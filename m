From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Contract for files containing secrets
Date: Sun, 02 Aug 2026 13:37:50 +0000
Message-ID: <495303.c5158255002@nixpkgs.nixlore.dev>
In-Reply-To: <495303@nixpkgs.nixlore.dev>
References: <495303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495303#issuecomment-5158255002
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in retrospect, i think we might as well reopen this (maybe with request/response naming as suggested at #522054).

if vars people would object to this abstraction i think their feedback would be of value (cc @prescientmoon, @mrVanDalo, @Lassulus), while for sops/age i think we could just provide an out-of-tree usage example.

the compatibility concern i'm not sure i follow, given stash would retain its support for path-typed secrets.
