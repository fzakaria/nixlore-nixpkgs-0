From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.dulwich if Git has `withBreakingChanges = true`
Date: Fri, 16 Oct 2026 10:34:44 +0000
Message-ID: <574788.c6213591019@nixpkgs.nixlore.dev>
In-Reply-To: <574788@nixpkgs.nixlore.dev>
References: <574788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574788#issuecomment-6213591019
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is potentially a significant problem because – via `python3Packages.breezy` – `hydra` depends on `dulwich`.
