From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix_2_3: drop and raise minver to 2.18
Date: Thu, 24 Jul 2025 21:11:37 +0000
Message-ID: <428076.c3114970356@nixpkgs.nixlore.dev>
In-Reply-To: <428076@nixpkgs.nixlore.dev>
References: <428076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428076#issuecomment-3114970356
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2.18 was dropped because

> the Nix team’s policy is to only support the latest version and the default version(s?) in Nixpkgs

and they became much more proactive about removing the packages outside of that recently.

2.18 is vulnerable to all the same stuff as 2.3, so re-adding it in the absence of anyone to maintain it doesn't seem like a viable way forward.
