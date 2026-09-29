From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nanobind: 2.13.0 -> 3.0.1
Date: Tue, 29 Sep 2026 01:38:09 +0000
Message-ID: <558385.c5881989209@nixpkgs.nixlore.dev>
In-Reply-To: <558385@nixpkgs.nixlore.dev>
References: <558385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558385#issuecomment-5881989209
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not an expert, but I suspect it's not that easy: the new version is not backwards compatible and will probably break a lot of packages. I would not merge it unless there's - somehow - a clear proof no builds are broken (even that may not be enough). A safer approach would be to introduce `nanobind_3` as a separate derivation and then migrate to it over time as consumers are ready.
