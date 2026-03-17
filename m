From: "skyethepinkcat" <skyethepinkcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cataclysm-dda: 0.H -> 0.H-2025-07-10-0402
Date: Tue, 17 Mar 2026 17:39:02 +0000
Message-ID: <499867.c4076780465@nixpkgs.nixlore.dev>
In-Reply-To: <499867@nixpkgs.nixlore.dev>
References: <499867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499867#issuecomment-4076780465
X-GitHub-Login: skyethepinkcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Its an unrelated issue so idk if this pull request is the right place to mention, but you can fix darwin builds with

`  env.NIX_CFLAGS_COMPILE = optionalString stdenv.hostPlatform.isDarwin "-Wno-missing-noreturn"; `
