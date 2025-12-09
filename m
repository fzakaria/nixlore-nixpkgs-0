From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ygege: init at 0.7.1
Date: Tue, 09 Dec 2025 01:23:21 +0000
Message-ID: <469008.r3554803748@nixpkgs.nixlore.dev>
In-Reply-To: <469008@nixpkgs.nixlore.dev>
References: <469008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469008#pullrequestreview-3554803748
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Few minor things, the `nixosModule.ygege: init` commit should also be renamed to `nixos/ygege: init` (see https://github.com/NixOS/nixpkgs/blob/master/nixos/README.md#commit-conventions) and include [release notes](https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual/release-notes) for 26.05.

Tests for the module would also be nice to have, though they aren't required.
