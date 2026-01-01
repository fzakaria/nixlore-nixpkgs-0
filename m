From: "saadndm" <saadndm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] impala: 0.6.0 -> 0.7.2
Date: Thu, 01 Jan 2026 22:22:48 +0000
Message-ID: <475157.c3704184290@nixpkgs.nixlore.dev>
In-Reply-To: <475157@nixpkgs.nixlore.dev>
References: <475157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475157#issuecomment-3704184290
X-GitHub-Login: saadndm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this affected by #145726?

Yes, but only on aarch64 musl, I fixed it by removing cargo/config.toml since it doesn't contain anything else.
