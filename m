From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libgit2: fix gitstats test
Date: Wed, 17 Dec 2025 17:45:25 +0000
Message-ID: <471488.r3588881546@nixpkgs.nixlore.dev>
In-Reply-To: <471488@nixpkgs.nixlore.dev>
References: <471488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471488#pullrequestreview-3588881546
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The following commit message is wrong `fix gitstats test` should be `fix gitstatus test`. I would probably squash that and the passthru commit into one since its not obvious why its being added to passthru on its own (alternatively, explain why in the passthru commit message).
