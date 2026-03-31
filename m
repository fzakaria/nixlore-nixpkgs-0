From: "bddvlpr" <bddvlpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwig-studio6: init at 6.0
Date: Tue, 31 Mar 2026 08:26:01 +0000
Message-ID: <505226.c4160829028@nixpkgs.nixlore.dev>
In-Reply-To: <505226@nixpkgs.nixlore.dev>
References: <505226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505226#issuecomment-4160829028
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `xorg` package set has been deprecated a while ago, all packages should just be top-level at this point so just remove the input. Also best to rebase your branch to upstream^^.
