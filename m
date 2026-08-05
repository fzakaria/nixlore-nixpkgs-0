From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: 8.8.1 -> 8.10.0
Date: Wed, 05 Aug 2026 18:07:06 +0000
Message-ID: <549414.c5195482308@nixpkgs.nixlore.dev>
In-Reply-To: <549414@nixpkgs.nixlore.dev>
References: <549414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549414#issuecomment-5195482308
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to skip tests tagged with `defrag` as they require the custom jemalloc, which we don't build by default. See #549488.
