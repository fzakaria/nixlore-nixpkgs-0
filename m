From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: rework Steam-shaped fhsenv building
Date: Sat, 02 Aug 2025 19:33:44 +0000
Message-ID: <428815.c3146686312@nixpkgs.nixlore.dev>
In-Reply-To: <428815@nixpkgs.nixlore.dev>
References: <428815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428815#issuecomment-3146686312
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

55432fae0e465683ea71bc18bd43334471ca0e0f removed `steam-fhsenv-without-steam` top-level and broke `steamPackages.steam-fhsenv-without-steam` alias. A possible fix:
- https://github.com/NixOS/nixpkgs/pull/430449
