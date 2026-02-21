From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/autossh-ng: init: autossh without autossh
Date: Sat, 21 Feb 2026 18:44:30 +0000
Message-ID: <490769.c3939230946@nixpkgs.nixlore.dev>
In-Reply-To: <490769@nixpkgs.nixlore.dev>
References: <490769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490769#issuecomment-3939230946
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A comment on the StackExchange question suggested adding `-o "UserKnownHostsFile=/dev/null" -o "StrictHostKeyChecking=no"` which seems sound.

I also want this, so I'm going to grab a copy of the module and run it.
