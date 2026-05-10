From: "singhc7" <singhc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apftool-rs: 0-unstable-2024-01-05 -> 1.2.3
Date: Sun, 10 May 2026 09:13:36 +0000
Message-ID: <518486.c4414921172@nixpkgs.nixlore.dev>
In-Reply-To: <518486@nixpkgs.nixlore.dev>
References: <518486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518486#issuecomment-4414921172
X-GitHub-Login: singhc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Force-pushed to bump to v1.2.3. Upstream landed test assertion fixes in suyulin/apftool-rs#11, so I dropped the checkFlags workaround — cargo test passes clean locally on aarch64-linux. PR is now a straight version bump with no skips.
