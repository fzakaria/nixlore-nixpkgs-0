From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: incus: VM agent isn't currently running (>= 6.17) [incus-agent is not longer available]
Date: Thu, 30 Oct 2025 15:37:28 +0000
Message-ID: <457018.c3468647298@nixpkgs.nixlore.dev>
In-Reply-To: <457018@nixpkgs.nixlore.dev>
References: <457018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457018#issuecomment-3468647298
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have nixos tests that validate incus agent starts up correctly inside a VM: https://github.com/NixOS/nixpkgs/blob/7cc29e6348870a31d5a038dd5f8dc368878e2950/nixos/tests/incus/incus-tests.nix#L372-L377

This passed in the linked PR, and I just re-verified it again locally. Most of the VM test suite would fail if the agent couldn't be reached.
