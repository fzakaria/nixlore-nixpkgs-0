From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python313Packages.atopile: 0.11.2 -> 0.12.4
Date: Tue, 26 Aug 2025 00:00:29 +0000
Message-ID: <435668.c3222088506@nixpkgs.nixlore.dev>
In-Reply-To: <435668@nixpkgs.nixlore.dev>
References: <435668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435668#issuecomment-3222088506
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't build/test this due to failing deps:

pygls: `E   AttributeError: module 'lsprotocol.types' has no attribute 'TextDocumentContentChangeEvent_Type1'`
