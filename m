From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babashka: Set DEPS_CLJ_TOOLS_VERSION
Date: Wed, 06 Aug 2025 07:58:21 +0000
Message-ID: <431336.c3157954088@nixpkgs.nixlore.dev>
In-Reply-To: <431336@nixpkgs.nixlore.dev>
References: <431336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431336#issuecomment-3157954088
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Arguably, this could be considered an upstream issue as anyone who invokes `deps.clj` through babashka with either of these environment variables set will (unknowingly) affect both processes. Perhaps babashka should unset environment variables which affect itself when spawning subprocesses?
