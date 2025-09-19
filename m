From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] qtcreator: 16.0.2 -> 17.0.0
Date: Fri, 19 Sep 2025 09:09:58 +0000
Message-ID: <444242.c3311375896@nixpkgs.nixlore.dev>
In-Reply-To: <444242@nixpkgs.nixlore.dev>
References: <444242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444242#issuecomment-3311375896
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Let me test 17.0.1.

In addition to upgrading to 17.0.1, there are two PRs that need to be considered for backport: the first removes useless dependencies, and the second changes the LLVM version used for building.

https://github.com/NixOS/nixpkgs/pull/422865
https://github.com/NixOS/nixpkgs/pull/436235
