From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {redis,valkey}: drop unused lua input
Date: Tue, 06 Oct 2026 02:02:57 +0000
Message-ID: <570626.c6007809339@nixpkgs.nixlore.dev>
In-Reply-To: <570626@nixpkgs.nixlore.dev>
References: <570626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570626#issuecomment-6007809339
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It actually is a patched version of lua with custom APIs and extra libraries. (i got this by diff-ing official lua 5.1.5 release with the vendored version)
