From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xbyak is affected by cmake4
Date: Sat, 11 Oct 2025 02:38:04 +0000
Message-ID: <450874.c3392795722@nixpkgs.nixlore.dev>
In-Reply-To: <450874@nixpkgs.nixlore.dev>
References: <450874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450874#issuecomment-3392795722
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think xbyak is broken as seen here: https://hydra.nixos.org/build/309210042

shiboken2 is currently broken though that renderdoc needs.
Fixed commit: https://github.com/NixOS/nixpkgs/pull/449160/commits/21120692bf1992569fcf4b9d4fc5b6ecc174199e

Or renderdoc could be removed from buildInputs.
