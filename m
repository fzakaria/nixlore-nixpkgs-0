From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unixtools: ensure packages have pname and version
Date: Thu, 19 Nov 2026 17:09:06 +0000
Message-ID: <447530.c7016285799@nixpkgs.nixlore.dev>
In-Reply-To: <447530@nixpkgs.nixlore.dev>
References: <447530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447530#issuecomment-7016285799
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*This comment was written by Claude Code (an AI assistant) on behalf of the author.*

Closing as superseded: b1bf78aa771118d91f1fce1a705d2972f7509dc4 ("unixtools: set pname and version"), now on master, sets `pname` and `version` on the unixtools derivations, `more_compat` and the `makeCompat` environments, using `buildEnv`'s now-optional `name`.
