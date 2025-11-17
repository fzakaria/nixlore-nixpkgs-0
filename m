From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.05] rust: 1.89.0 -> 1.90.0
Date: Mon, 17 Nov 2025 14:56:35 +0000
Message-ID: <462454.r3473145453@nixpkgs.nixlore.dev>
In-Reply-To: <462454@nixpkgs.nixlore.dev>
References: <462454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462454#pullrequestreview-3473145453
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

As you'll already have seen, we do not update the default Rust compiler version on stable releases, due to packages that might be using nightly features.
