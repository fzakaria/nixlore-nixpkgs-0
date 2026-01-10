From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nzbhydra2: fix fetchedMavenDeps hash
Date: Sat, 10 Jan 2026 16:50:44 +0000
Message-ID: <475604.c3733214116@nixpkgs.nixlore.dev>
In-Reply-To: <475604@nixpkgs.nixlore.dev>
References: <475604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475604#issuecomment-3733214116
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any update on this? If `fetchMavenDeps` cannot guarantee determinism, I suggest reverting to the pre-"build from source" setup temporarily, so we get time to investigate the issue and we don't block updates.
