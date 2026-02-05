From: "kadaan" <kadaan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bats: 1.12.0 -> 1.13.0
Date: Thu, 05 Feb 2026 16:27:34 +0000
Message-ID: <487076.c3854766497@nixpkgs.nixlore.dev>
In-Reply-To: <487076@nixpkgs.nixlore.dev>
References: <487076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487076#issuecomment-3854766497
X-GitHub-Login: kadaan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback @abathur.  It did seem odd that the hash didn't get updated.

I used nix-update and nix-review to do the update, so I expected the had to be updated.  That said, where is the documentation on how to correctly author and locally test an update to a nix package?

Lastly, has a bug been filed on bats-core to fix the test issue? The linked PR was created on 11/05/2025, but I don't see any issues on bats-core around that time that seem to be related, but I might have missed them.
