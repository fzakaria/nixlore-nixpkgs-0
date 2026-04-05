From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonmail-bridge: 3.21.2 -> 3.23.1
Date: Sun, 05 Apr 2026 15:51:58 +0000
Message-ID: <506668.r4059595269@nixpkgs.nixlore.dev>
In-Reply-To: <506668@nixpkgs.nixlore.dev>
References: <506668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506668#pullrequestreview-4059595269
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the update, I'd been meaning to get round to it, just two immediate points to sort out:
1. Upstream `v3.24.0` is marked as a pre-release, while `v3.23.1` is the latest stable release. This should target the latest stable release instead. Nixpkgs does allow separate stable and pre-release variants when there is a reason to package both, but I don't think that applies here: https://github.com/NixOS/nixpkgs/blob/5965b1489ec832fd676702bb7d15427d2232d2f9/pkgs/README.md#L475-L477 
2. The commit message also needs a little more context: for simple package updates, nixpkgs asks for a reference to the release notes or changelog in the commit message, and more extensive upgrades need a more descriptive message: https://github.com/NixOS/nixpkgs/blob/5965b1489ec832fd676702bb7d15427d2232d2f9/CONTRIBUTING.md#L544-L548
