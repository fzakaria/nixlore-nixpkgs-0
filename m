From: "Sighery" <Sighery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/syncthing-relay: Support private relays
Date: Sun, 12 Jul 2026 19:03:56 +0000
Message-ID: <541149.c4952389974@nixpkgs.nixlore.dev>
In-Reply-To: <541149@nixpkgs.nixlore.dev>
References: <541149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541149#issuecomment-4952389974
X-GitHub-Login: Sighery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is somewhat related to #513794. None of the changes are overlapping, but having the key and cert file options would be helpful for having a reproducible Syncthing Relay setup. Otherwise on each new installation, the Relay would generate new certificates, and would end up with a different ID.
