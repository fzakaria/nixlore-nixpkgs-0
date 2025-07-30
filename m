From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-containers: actually eliminate costs if no containers are used
Date: Wed, 30 Jul 2025 00:19:46 +0000
Message-ID: <427001.c3134470508@nixpkgs.nixlore.dev>
In-Reply-To: <427001@nixpkgs.nixlore.dev>
References: <427001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427001#issuecomment-3134470508
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's only the CLI tool that would be affected, right, since we only generate systemd services for declaratively-specified containers anyway? I don't think we should use `stateVersion` for mere presence of a CLI tool. Should definitely get a release note and a list in the thread after merge though. (And probably we could drop it from the perlless profile too?)
