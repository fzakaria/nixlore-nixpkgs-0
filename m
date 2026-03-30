From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crun: enable libkrun support when applicable
Date: Mon, 30 Mar 2026 07:05:49 +0000
Message-ID: <504644.r4028475449@nixpkgs.nixlore.dev>
In-Reply-To: <504644@nixpkgs.nixlore.dev>
References: <504644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504644#pullrequestreview-4028475449
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Minor nits: the diff includes two unrelated blank line removals (after `}:` and before `in`). Please revert those.

Main concern is the `LD_LIBRARY_PATH` wrapper, see inline comment.
