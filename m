From: "ztzg" <ztzg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mergerfs: 2.41.1 -> 2.42.0
Date: Thu, 14 May 2026 13:44:04 +0000
Message-ID: <514409.c4451215526@nixpkgs.nixlore.dev>
In-Reply-To: <514409@nixpkgs.nixlore.dev>
References: <514409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514409#issuecomment-4451215526
X-GitHub-Login: ztzg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @trapexit,

> What is that hash of?

The content hash. More specifically, the "recursive" (i.e., [non `--flat` ](https://nix.dev/manual/nix/2.34/command-ref/nix-hash#options)) hash of the checked-out Git tree (without `.git`), encoded with the [SRI](https://www.w3.org/TR/sri-2/) convention.

> The releases are the releases. Not accidental taggings (which happened here.)

Just guessing here: accessing releases might require GitHub API access, whereas tags are "naturally" fetched via the Git protocol.

As for the accidental tagging, it explains the mismatch—thank you for the confirmation!
