From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensordict: fix hash
Date: Wed, 08 Apr 2026 22:45:11 +0000
Message-ID: <507990.c4210181127@nixpkgs.nixlore.dev>
In-Reply-To: <507990@nixpkgs.nixlore.dev>
References: <507990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507990#issuecomment-4210181127
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why the `python313Packages.torchrl` rebuild, and only 313?

`torchrl` depends on `tensorflow` which is (still!) incompatible with python>=3.14.
