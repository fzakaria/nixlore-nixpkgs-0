From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.91.1 -> 1.92.0
Date: Tue, 16 Dec 2025 11:37:33 +0000
Message-ID: <470993.c3660098428@nixpkgs.nixlore.dev>
In-Reply-To: <470993@nixpkgs.nixlore.dev>
References: <470993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470993#issuecomment-3660098428
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should just add `-A missing-docs` to our `RUSTDOCFLAGS`. Missing documentation is upstream's concern, but not really ours — it shouldn't prevent us upgrading.
