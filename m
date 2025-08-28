From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osm-gps-map: fix build
Date: Thu, 28 Aug 2025 08:42:57 +0000
Message-ID: <436257.c3232533053@nixpkgs.nixlore.dev>
In-Reply-To: <436257@nixpkgs.nixlore.dev>
References: <436257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436257#issuecomment-3232533053
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry for reopening, but what caused this? The inputs remained the same, so did something change in the way packages are built? (I did the previous change to this package and am wondering if this breakage was foreseeable.)

Haven't looked too deeply into but I generally think it's a good idea to regenerate configure scripts, in Debian it's even a policy - because we build "from source" and have the option to apply patches to autoconf/automake if needed and also get new fixed versions for m4 macros.
