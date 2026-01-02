From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] boxfort: 0.1.4 -> 0.1.5; criterion: 2.4.2 -> 2.4.3
Date: Fri, 02 Jan 2026 12:35:05 +0000
Message-ID: <455711.c3705239303@nixpkgs.nixlore.dev>
In-Reply-To: <455711@nixpkgs.nixlore.dev>
References: <455711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455711#issuecomment-3705239303
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`openroad` depends `or-tools` depends `scipopt-scip` build-depends `criterion`. (`nix why-depends` doesn’t see build dependencies unless you invoke it on the derivation rather than the output.)
