From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: reduce // merges, optimize ++ chains across hot paths
Date: Sun, 05 Apr 2026 07:41:13 +0000
Message-ID: <506793.c4188472063@nixpkgs.nixlore.dev>
In-Reply-To: <506793@nixpkgs.nixlore.dev>
References: <506793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506793#issuecomment-4188472063
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eh, which nix version did you use to benchmark stuff? Generally, // with a small RHS should be very cheap on newer cppnix.
