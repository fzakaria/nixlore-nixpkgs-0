From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-go: enable static build via CGO_ENABLED=0
Date: Tue, 16 Sep 2025 20:36:50 +0000
Message-ID: <440958.c3300276513@nixpkgs.nixlore.dev>
In-Reply-To: <440958@nixpkgs.nixlore.dev>
References: <440958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440958#issuecomment-3300276513
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I think I misread your PR description initially.

IMO, we shouldn't disable it unconditionally just to get a static binary -- that's what `isStatic` is for.

If you disable cgo and build w/ `pkgsStatic`, how does that look? Can you provide logs? It's very possible that it's ~simple to fix.

(tbh even if you keep it enabled it should work ideally -- can we see logs for both cases?)
