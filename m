From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.submoduleWith: prevent duplication from reimport
Date: Tue, 14 Apr 2026 20:46:38 +0000
Message-ID: <506165.c4247036735@nixpkgs.nixlore.dev>
In-Reply-To: <506165@nixpkgs.nixlore.dev>
References: <506165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506165#issuecomment-4247036735
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closed.

For other people wanting this, you should suggest they use `_prefix` module argument in combination with `mkForce` to override this value in a controllable way, silencing the warning.
