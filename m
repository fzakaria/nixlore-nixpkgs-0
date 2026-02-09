From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia_111{,-bin}: 1.11.8 -> 1.11.9
Date: Mon, 09 Feb 2026 13:31:20 +0000
Message-ID: <488402.c3871728057@nixpkgs.nixlore.dev>
In-Reply-To: <488402@nixpkgs.nixlore.dev>
References: <488402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488402#issuecomment-3871728057
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this release fix build with gcc15?

I don't think so: commit log doesn't contain anything about gcc (on a shallow look) and https://github.com/JuliaLang/julia/issues/58478 isn't closed yet. Trying to build locally without GCC14 pin now.

upd: it fails to build without GCC14 pin
