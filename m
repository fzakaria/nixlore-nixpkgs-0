From: "jherland" <jherland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.comet-ml: 3.58.1 -> 3.58.3
Date: Tue, 16 Jun 2026 08:45:05 +0000
Message-ID: <490038.r4504665497@nixpkgs.nixlore.dev>
In-Reply-To: <490038@nixpkgs.nixlore.dev>
References: <490038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490038#pullrequestreview-4504665497
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It seems upgrading comet-ml by itself causes executorch to break. Upgrading both at the same time appears to work (see #532236).
