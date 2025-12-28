From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: 258.3 -> 259
Date: Sun, 28 Dec 2025 15:16:03 +0000
Message-ID: <472008.c3694819266@nixpkgs.nixlore.dev>
In-Reply-To: <472008@nixpkgs.nixlore.dev>
References: <472008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472008#issuecomment-3694819266
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My musl VM does not currently compile as bootstrap tools are broken until https://github.com/NixOS/nixpkgs/pull/473403 gets resolved. Iirc that one is waiting for infra team. Building my own bootstrap tools, i got slightly further, but not super far with gcc 15. I'll need to revisit this, and there is significant work to do.

That said: We *should* be able to just blanket-drop all musl specific patches here.
