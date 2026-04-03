From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sandhole: init module
Date: Fri, 03 Apr 2026 08:06:30 +0000
Message-ID: <476020.r4054751180@nixpkgs.nixlore.dev>
In-Reply-To: <476020@nixpkgs.nixlore.dev>
References: <476020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476020#pullrequestreview-4054751180
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't see how disabling a large part of the default firewall because this service *could* use those ports is a good compromise. Especially seemingly without any checks whether those are used by another service.

---

In addition, I don't understand what would be gained by packaging this in nixpkgs at all as you, the author, are already shipping a nix flake upstream (good!)
