From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.94.1 -> 1.95.0
Date: Sat, 18 Apr 2026 07:09:42 +0000
Message-ID: <510674.c4273092124@nixpkgs.nixlore.dev>
In-Reply-To: <510674@nixpkgs.nixlore.dev>
References: <510674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510674#issuecomment-4273092124
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All kinds of subtle things go wrong if we don't use jemalloc from Nixpkgs. Does adding rust-jemalloc-sys or rust-jemalloc-sys-unprefixed to the buildInputs of the failing derivation solve the problem?
