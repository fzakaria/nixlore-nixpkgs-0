From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clippy: fix cross linting
Date: Fri, 15 Aug 2025 18:01:30 +0000
Message-ID: <434028.c3192323667@nixpkgs.nixlore.dev>
In-Reply-To: <434028@nixpkgs.nixlore.dev>
References: <434028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434028#issuecomment-3192323667
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't clippy-driver basically a rustc? I remember that until recently the way to do clippy with Meson was just to set `RUSTC=clippy-driver`. Can't we reuse the rustc wrapper?
