From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [python-updates] haskell.compiler.*: fix user's guide build with Sphinx 9
Date: Wed, 28 Jan 2026 23:00:11 +0000
Message-ID: <484745.c3814362206@nixpkgs.nixlore.dev>
In-Reply-To: <484745@nixpkgs.nixlore.dev>
References: <484745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484745#issuecomment-3814362206
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's very confusing why we are even evaluating armv7l-linux in CI in the first place and why it tries to go past the `meta.platforms`. cc @wolfgangwalther
