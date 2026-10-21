From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] swift: 6.3.3 -> 6.4.0
Date: Wed, 21 Oct 2026 23:48:46 +0000
Message-ID: <574002.c6329133583@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002#issuecomment-6329133583
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last change was to move `swiftpmDepsUpdater` to `swift-packages.nix`. Technically, it’s a function, which shouldn’t be in `by-name`. I also tested SourceKit-LSP with VS Code. I got autocompletion popups, so I assume it’s (finally) working.
