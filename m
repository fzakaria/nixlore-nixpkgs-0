From: "Nebucatnetzer" <Nebucatnetzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecapture: 1.5.2 -> 2.11.0
Date: Sun, 15 Nov 2026 18:41:03 +0000
Message-ID: <588367.c6899348025@nixpkgs.nixlore.dev>
In-Reply-To: <588367@nixpkgs.nixlore.dev>
References: <588367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588367#issuecomment-6899348025
X-GitHub-Login: Nebucatnetzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit: Ah shit nevermind, I just realised that the VM tests aren't in the patch and I already deleted the code (and that path isn't in my backups) :grin: .

@gabyx we did some additional work with Claude today (more for fun than anything else) based on the PR from @l0b0 here: https://github.com/NixOS/nixpkgs/pull/588256
Don't know how useful it is, as it was really hard for us to understand what is even going on with the package, building and tests.

It builds and the tests seem to be working as well but I'm not 100% sure because some of them don't work in the sandbox but should be working now in the VM.

Here's the patch:
[ecapture-test-skips.patch](https://github.com/user-attachments/files/34881261/ecapture-test-skips.patch)
