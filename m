From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: revert accursed curl patch from nix too
Date: Sun, 12 Jul 2026 10:07:41 +0000
Message-ID: <537234.c4950788428@nixpkgs.nixlore.dev>
In-Reply-To: <537234@nixpkgs.nixlore.dev>
References: <537234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537234#issuecomment-4950788428
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As curl 8.21.0 is now on staging and master, you need to revert the patch as its part of curl 8.21.0: https://github.com/NixOS/nixpkgs/commit/200ea92beda611794cfea33cfe23b314fab66d00
