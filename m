From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/release: remove tests.allDrivers
Date: Tue, 16 Jun 2026 18:30:50 +0000
Message-ID: <532396.c4722045579@nixpkgs.nixlore.dev>
In-Reply-To: <532396@nixpkgs.nixlore.dev>
References: <532396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532396#issuecomment-4722045579
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] In https://github.com/NixOS/nixpkgs/pull/176581 vcunat noted that an `allDrivers` cyclic attribute was solved.
  I've confirmed that the `tests.allDrivers` does not exist at all after this commit, so not just shadowed by a redefinition.
