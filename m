From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcp: 0.24.8 -> 0.24.9
Date: Mon, 02 Nov 2026 16:54:52 +0000
Message-ID: <581727.r5740143920@nixpkgs.nixlore.dev>
In-Reply-To: <581727@nixpkgs.nixlore.dev>
References: <581727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581727#pullrequestreview-5740143920
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. src hash matches (rebuilt xcp-v0.24.9 from git), cargoHash is right, builds on x86_64-linux and the cargo tests pass. ran it: xcp -r on a small tree with a random 100k file is byte-identical, --no-clobber errors out as expected. 0.24.9 is just dep bumps + SECURITY.md. unrelated nit: meta.changelog uses v${version} but the upstream tag is xcp-v${version}.

Reviewed-by: kamadorueda <kamadorueda@users.noreply.github.com>
