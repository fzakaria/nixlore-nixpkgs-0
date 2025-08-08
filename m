From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: 0.1.14 -> 0.1.18
Date: Fri, 08 Aug 2025 15:06:17 +0000
Message-ID: <432020.r3101162638@nixpkgs.nixlore.dev>
In-Reply-To: <432020@nixpkgs.nixlore.dev>
References: <432020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432020#pullrequestreview-3101162638
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There are still 2 occurrences of the version attribute, this is wrong.

How about a different approach here? You're doing that to get the a revision ID, how about doing like in here? https://github.com/NixOS/nixpkgs/blob/9e4218613d3bf5601aef760f4301997183198294/pkgs/by-name/gl/glab/package.nix#L24
