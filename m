From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad: fix aarch64 portability to large pagesizes
Date: Thu, 30 Jul 2026 18:58:04 +0000
Message-ID: <547489.c5135050169@nixpkgs.nixlore.dev>
In-Reply-To: <547489@nixpkgs.nixlore.dev>
References: <547489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547489#issuecomment-5135050169
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would using the rust-jemalloc-sys package as an input work?  It's preferable if it does, because it means the package doesn't build its own jemalloc at all, meaning all of Nixpkgs' settings are applied rather than just one.
