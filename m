From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyroaring: 1.0.2 -> 1.0.3
Date: Wed, 12 Nov 2025 13:04:07 +0000
Message-ID: <450330.c3521843291@nixpkgs.nixlore.dev>
In-Reply-To: <450330@nixpkgs.nixlore.dev>
References: <450330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450330#issuecomment-3521843291
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and revert [c92de0a](https://github.com/NixOS/nixpkgs/commit/c92de0a516ea1ace0cad87a744e3ffe02986b6ca)., as `pyroaring` v1.0.3 fixes the need for that commit.

This is not technically a revert as we use it in nixpkgs. 😅 The change itself is and was good but it is being removed as part of the upgrade. I squashed the commits together.
