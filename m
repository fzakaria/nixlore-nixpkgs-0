From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yara: 4.5.7 -> 4.6.0
Date: Wed, 09 Dec 2026 23:45:55 +0000
Message-ID: <582475.r6271301944@nixpkgs.nixlore.dev>
In-Reply-To: <582475@nixpkgs.nixlore.dev>
References: <582475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582475#pullrequestreview-6271301944
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

changelogs and a quick skim of the diff look fine. `yara` builds on all three major platforms, and built all direct dependents (`imhex spyre dumpyara python3Packages.yara-python ghidra-extensions.ghidraninja-ghidra-scripts binlore`) just fine on x86_64-linux. notably, this fixes the build with openssl 4.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
