From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leaf-markdown-viewer: add missing oniguruma to fix build
Date: Sun, 08 Nov 2026 18:23:31 +0000
Message-ID: <585010.r5819068214@nixpkgs.nixlore.dev>
In-Reply-To: <585010@nixpkgs.nixlore.dev>
References: <585010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585010#pullrequestreview-5819068214
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

looks like upstream does indeed pull in oniguruma: https://github.com/RivoLink/leaf/blob/524397c2d767345f41966f84f835d65fa3fc3f5f/Cargo.toml#L22

built and tested some basic usage on x86_64-linux, where this looks good, and `ldd` shows that this links correctly. thanks!

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
