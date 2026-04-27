From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: fix `overrideAttrs` behavior for `cargoHash`
Date: Mon, 27 Apr 2026 23:35:51 +0000
Message-ID: <514218.c4331251642@nixpkgs.nixlore.dev>
In-Reply-To: <514218@nixpkgs.nixlore.dev>
References: <514218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514218#issuecomment-4331251642
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR seems like a combination of
- #472287
- #435239

It also shares a design pitfall PR #472287 used to have.
