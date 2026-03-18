From: "rharish101" <rharish101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/containers: pam_lastlog2 breaks machinectl shell inside nspawn containers
Date: Wed, 18 Mar 2026 19:32:34 +0000
Message-ID: <501050.c4085096888@nixpkgs.nixlore.dev>
In-Reply-To: <501050@nixpkgs.nixlore.dev>
References: <501050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501050#issuecomment-4085096888
X-GitHub-Login: rharish101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds like #493934. The fix is in #495347, but it hasn't been merged to `master` yet, only to `staging-next`. Meanwhile, the upstream fix is in https://github.com/util-linux/util-linux/commit/515b08cecc57019d96ee652c616fa821a857b236, but that hasn't been released either.
