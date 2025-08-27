From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: git-branchless (Rust)
Date: Wed, 27 Aug 2025 13:22:47 +0000
Message-ID: <437051.c3228195361@nixpkgs.nixlore.dev>
In-Reply-To: <437051@nixpkgs.nixlore.dev>
References: <437051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437051#issuecomment-3228195361
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out it's actually easier to patch it downstream (than upstream) as Nixpkgs vendors dependencies before actually compiling. A tentative fix:
- #437517
