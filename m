From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbc: 2.10.4 -> 2.10.12
Date: Mon, 25 Aug 2025 13:55:15 +0000
Message-ID: <435904.c3220385631@nixpkgs.nixlore.dev>
In-Reply-To: <435904@nixpkgs.nixlore.dev>
References: <435904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435904#issuecomment-3220385631
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `cgl` and `clp` to `propagatedBuildInputs` instead of `buildInputs` fixes `or-tools` being unhappy, ~but I'd still like to understand what's going on before just slapping this on, to see if that's the proper way to solve it.~

`cbc` lists `cgl` and `clp` in its `.pc` requirements, so it needs to be propagated.
