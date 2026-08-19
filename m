From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mlx: 0.32.0 -> 0.32.1
Date: Wed, 19 Aug 2026 01:12:00 +0000
Message-ID: <553803.r4967531241@nixpkgs.nixlore.dev>
In-Reply-To: <553803@nixpkgs.nixlore.dev>
References: <553803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553803#pullrequestreview-4967531241
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Breaks darwin because the test suite now calls `sysctl`. Also maybe breaks `mlx-vlm`, need to look at why it fails now.
