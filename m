From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: warn when command exits but stdout stays open
Date: Mon, 22 Dec 2025 19:18:30 +0000
Message-ID: <471141.c3683799985@nixpkgs.nixlore.dev>
In-Reply-To: <471141@nixpkgs.nixlore.dev>
References: <471141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471141#issuecomment-3683799985
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> there's a direct contradiction

True, but that's not apparent from, for instance, just the name of the method. `succeed` is a deceptive name for the *two* things it does. Arguably that should be fixed too, and that could be another angle to solve the issue.
Takes more time and relearning though.

> AF_VSOCK

Definitely good, but less portable, so I don't know if we'll end up replacing it entirely, but the serial backdoor can be brought back if needed for non-NixOS, which is not really a thing yet anyway.
