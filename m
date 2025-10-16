From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] time: fix build on non-glibc
Date: Thu, 16 Oct 2025 17:44:24 +0000
Message-ID: <447166.c3412059630@nixpkgs.nixlore.dev>
In-Reply-To: <447166@nixpkgs.nixlore.dev>
References: <447166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447166#issuecomment-3412059630
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I see you conditionally applying Fedora's patch on non-musl, which we know to be broken for musl, rather than applying the patch offered to upstream that shouldn't be broken on anything.
