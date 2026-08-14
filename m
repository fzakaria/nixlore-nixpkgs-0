From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pumpkin: init at 0-unstable-2026-07-25; nixos/pumpkin: init module
Date: Fri, 14 Aug 2026 14:36:46 +0000
Message-ID: <545183.c5294546101@nixpkgs.nixlore.dev>
In-Reply-To: <545183@nixpkgs.nixlore.dev>
References: <545183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545183#issuecomment-5294546101
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> with something along the lines of

`cargoPatches` is just the same but also uses the patch when it's fetching the dependencies, important if the PR touches cargo.toml/cargo.lock

---

That should be just about it, running a nixpkgs-review now.
I'll give it another once over but the only other thing that comes to mind is we could update to today's commit but that can be a follow up PR
