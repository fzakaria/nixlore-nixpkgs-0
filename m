From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gitlab: 18.11.7 -> 19.0.4
Date: Wed, 29 Jul 2026 16:00:28 +0000
Message-ID: <535595.rc3676013066@nixpkgs.nixlore.dev>
In-Reply-To: <535595.rc3667801973@nixpkgs.nixlore.dev>
References: <535595@nixpkgs.nixlore.dev> <535595.rc3667801973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535595#discussion_r3676013066
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab/default.nix b/nixos/modules/services/misc/gitlab/default.nix

hmm, not sure about that. This seems counterintuitive for a user that has a postgres running on some other server. To my knowledge, the postgresql commands are compatible when client/server versions differ, but I couldn't find confirmation for that.

For now, I bumped this to 17 and then we can see.
