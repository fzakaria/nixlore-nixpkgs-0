From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tree-sitter: 0.26.11 -> 0.27.1
Date: Sun, 18 Oct 2026 04:05:13 +0000
Message-ID: <572638.c6245475114@nixpkgs.nixlore.dev>
In-Reply-To: <572638@nixpkgs.nixlore.dev>
References: <572638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572638#issuecomment-6245475114
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is not a blocker from my side, but some of the overridden packages you built (as mentioned in the description) would make for fine additions to `passthru.tests`,e.g.

Oh interesting, would this allow that feature-gated version to be tested/built? We've had a lot of issues with `wasmSupport` lagging behind and breaking after updates to the main tree-sitter and I wonder if that would help remedy that.
