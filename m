From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/polkit: reload if rule-file was changed
Date: Wed, 19 Nov 2025 21:33:09 +0000
Message-ID: <460903.c3554718930@nixpkgs.nixlore.dev>
In-Reply-To: <460903@nixpkgs.nixlore.dev>
References: <460903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460903#issuecomment-3554718930
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some extra info:
https://github.com/NixOS/nixpkgs/blob/89c2b2330e733d6cdb5eae7b899326930c2c0648/nixos/modules/system/etc/etc.nix#L225-L230
Source is automatically populated as a test writer derivation if text is non-empty. So it might be sense to reload on source change instead.
