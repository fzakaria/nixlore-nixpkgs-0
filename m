From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leanify: unstable-2025-05-15 -> 0.4.3-unstable-2025-12-12
Date: Mon, 15 Dec 2025 08:57:48 +0000
Message-ID: <470882.c3654503751@nixpkgs.nixlore.dev>
In-Reply-To: <470882@nixpkgs.nixlore.dev>
References: <470882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470882#issuecomment-3654503751
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new commit adds a make install target, however it seems to not work with the default nixpkgs DESTDIR mechanic. As it also only just moves over the binary, we can leave the installPhase as-is.
