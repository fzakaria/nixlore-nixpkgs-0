From: "rebmit" <rebmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/sources: remove absolute path literals
Date: Wed, 06 May 2026 12:32:58 +0000
Message-ID: <514226.c4387968766@nixpkgs.nixlore.dev>
In-Reply-To: <514226@nixpkgs.nixlore.dev>
References: <514226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514226#issuecomment-4387968766
X-GitHub-Login: rebmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change seems to break `commitIdFromGitRepo` in worktree setups, where `path` can be `"../.."` when read from the `commondir` file.
