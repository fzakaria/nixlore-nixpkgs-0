From: "DESPsyched" <DESPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.kafka-python: 3.0.11 -> 3.0.12
Date: Sun, 01 Nov 2026 14:47:59 +0000
Message-ID: <581654.c6559510331@nixpkgs.nixlore.dev>
In-Reply-To: <581654@nixpkgs.nixlore.dev>
References: <581654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581654#issuecomment-6559510331
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unrelated to the version bump, I noticed that `kafka-python` depends on `botocore` and `gssapi` as optional dependencies but doesn't declare them in its `pyproject.toml`. Odd.
