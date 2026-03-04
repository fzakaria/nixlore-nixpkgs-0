From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_22: 22.1.0-rc3 -> 22.1.2
Date: Wed, 04 Mar 2026 16:17:14 +0000
Message-ID: <493742.c3998584906@nixpkgs.nixlore.dev>
In-Reply-To: <493742@nixpkgs.nixlore.dev>
References: <493742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493742#issuecomment-3998584906
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> awkward that llvmPackages_latest will end up broken on darwin until next staging cycle if this lands now.

I assume the staging cycle will land not too long from now. We certainly could wait, we have a couple weeks till 22.1.1. Plus, `llvmPackages_22` isn't a dependency right now for anything blocking on Darwin so I assume this should be fine if we do want to merge now.
