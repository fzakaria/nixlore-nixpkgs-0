From: "VZstless" <VZstless@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clashtui: add module and test
Date: Sun, 12 Jul 2026 10:28:37 +0000
Message-ID: <527656.c4950841516@nixpkgs.nixlore.dev>
In-Reply-To: <527656@nixpkgs.nixlore.dev>
References: <527656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527656#issuecomment-4950841516
X-GitHub-Login: VZstless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you sure default config should be installed in share not in etc? Don't forget that daemon will call some of these files to setup.
