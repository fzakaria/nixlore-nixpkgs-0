From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix: Apply upstream patch to raise functional2 test timeout
Date: Tue, 30 Jun 2026 12:42:07 +0000
Message-ID: <532989.c4843576403@nixpkgs.nixlore.dev>
In-Reply-To: <532989@nixpkgs.nixlore.dev>
References: <532989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532989#issuecomment-4843576403
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross-posting my report from matrix into here.

`> 80/80 installcheck - lix:functional2                                             TIMEOUT        300.28s   killed by signal 15 SIGTERM`
Just ran into a test timeout on my shitty overloaded `aarch64-linux` builder. It really did not appreciate building kernel and testing functional2 at the same time. [...] I understand why there is a timeout, but i am willing to wait longer than just 5min when i tell that underpowered box to rebuild itself from source over night.


I don't see much reason to have the longer timeout be platform conditional, imo a longer timeout for everything may make sense.
