From: "joslynesser" <joslynesser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacetimedb: provide GIT_HASH at compile time for codegen in 1.3.0
Date: Tue, 19 Aug 2025 21:55:22 +0000
Message-ID: <435103.c3202364884@nixpkgs.nixlore.dev>
In-Reply-To: <435103@nixpkgs.nixlore.dev>
References: <435103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435103#issuecomment-3202364884
X-GitHub-Login: joslynesser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of rewriting `build.rs` to explicitly set `GIT_HASH`, I found a much cleaner solution by setting `leaveDotGit = true` to let `build.rs` read from the local git dir. Force pushed the cleaner change 👍 Running `nixpkgs-review` as soon as current checks pass.
