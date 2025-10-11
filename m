From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ups: ups-killpower add logging, fix command permission
Date: Sat, 11 Oct 2025 07:22:14 +0000
Message-ID: <450541.c3393015778@nixpkgs.nixlore.dev>
In-Reply-To: <450541@nixpkgs.nixlore.dev>
References: <450541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450541#issuecomment-3393015778
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll do some more thinking, but in the meantime I'd like to mention that UPS shutdown worked in NixOS 24.11 (thanks to [21529d1](https://github.com/NixOS/nixpkgs/commit/21529d18130c52ac7b00fd461b182686ce9a66d1)), but was probably broken with the permission error in NixOS 25.05 due to [710e189](https://github.com/NixOS/nixpkgs/commit/710e189c6e3d4a8d04fd040b70353819c541080a). I'd like to have a hotfix that can be backported to NixOS 25.05.

Interesting: https://github.com/NixOS/nixpkgs/pull/318630#issuecomment-2813667704
