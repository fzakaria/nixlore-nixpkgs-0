From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immichframe: init at 1.0.29.0, nixos/immichframe: init module
Date: Fri, 10 Jul 2026 18:50:36 +0000
Message-ID: <463563.c4938508458@nixpkgs.nixlore.dev>
In-Reply-To: <463563@nixpkgs.nixlore.dev>
References: <463563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463563#issuecomment-4938508458
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all, it's not a requirement and was basically a trivial alternative to the "drop the module." The threat model of immichframe is mostly access through localhost, which made this really not much of an issue to begin with. If you're a local user, you can already do much worse things.

But, yes, it results in a ton of duplicate hardening options sprayed across nixpkgs. Further, when systemd adds a hardening option, it's obviously not going to be there by default. We really need something better.
