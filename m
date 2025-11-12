From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llvm
Date: Wed, 12 Nov 2025 18:54:21 +0000
Message-ID: <460725.c3523442023@nixpkgs.nixlore.dev>
In-Reply-To: <460725@nixpkgs.nixlore.dev>
References: <460725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460725#issuecomment-3523442023
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. The reproducer isn't good enough, it would be more helpful to have a specific attribute in nixpkgs to try.
2. I recognize this issue and there's things in your build vs Hydra's build that do not reflect the current state
3. The issue mentions unstable but looking at your Flake, it's using nixpkgs from July and there's been a decent amount of changes since then
