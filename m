From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] television: 0.11.9 -> 0.13.2
Date: Sun, 10 Aug 2025 14:20:02 +0000
Message-ID: <432294.r3103642240@nixpkgs.nixlore.dev>
In-Reply-To: <432294@nixpkgs.nixlore.dev>
References: <432294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432294#pullrequestreview-3103642240
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Build fails with `television@0.13.2 requires rustc 1.87`

We'll need to backport the last version that supports Rust 1.86 instead
