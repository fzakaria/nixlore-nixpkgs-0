From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yb: 0.1.0 -> 0.4.2, rewrite in Rust
Date: Wed, 01 Apr 2026 15:13:37 +0000
Message-ID: <504327.c4170799417@nixpkgs.nixlore.dev>
In-Reply-To: <504327@nixpkgs.nixlore.dev>
References: <504327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504327#issuecomment-4170799417
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @quantenzitrone , I implemented the requested changes, except moving the test to nixos/tests/.

I believe passthru.tests might be the right location, because the test exercises the yb package itself (its CLI and PIV stack), not a NixOS service or module. Do you see it differently?
