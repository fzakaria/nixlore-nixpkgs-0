From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: fix modprobe
Date: Mon, 20 Apr 2026 22:00:22 +0000
Message-ID: <507397.c4284556931@nixpkgs.nixlore.dev>
In-Reply-To: <507397@nixpkgs.nixlore.dev>
References: <507397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507397#issuecomment-4284556931
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nikstur The upstream change was backported to the 258.* branch as well so we need to backport this fix to NixOS 25.11 as well.

Backport commit: https://github.com/systemd/systemd/commit/ac6bc349bf893ee7a79103e8ad026d7743e11ec3
