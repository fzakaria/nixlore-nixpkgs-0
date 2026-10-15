From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dislocker: 0.7.3-unstable-2025-09-07 -> 0.7.3-unstable-2026-08-31
Date: Thu, 15 Oct 2026 04:27:39 +0000
Message-ID: <574132.c6184411918@nixpkgs.nixlore.dev>
In-Reply-To: <574132@nixpkgs.nixlore.dev>
References: <574132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574132#issuecomment-6184411918
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update fails to compile on aarch64-darwin (this is an upstream issue). Can you set `meta.broken = stdenv.hostPlatform.isDarwin`?
