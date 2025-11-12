From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 1.141.0 -> 1.142.0
Date: Wed, 12 Nov 2025 15:56:07 +0000
Message-ID: <460787.c3522659326@nixpkgs.nixlore.dev>
In-Reply-To: <460787@nixpkgs.nixlore.dev>
References: <460787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460787#issuecomment-3522659326
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot backport: we have too python packages being too old on stable and at least one backport is non-trivial (i.e. either staging cycle or overriding python in-place).

If nobody from the other maintainers objects, I'd stop backporting synapse to 25.05 now. If there's a security advisory, we can still reconsider.
