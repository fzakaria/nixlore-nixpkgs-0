From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildFishPlugin: allow `finalAttrs` pattern
Date: Tue, 30 Jun 2026 19:11:12 +0000
Message-ID: <536604.r4603141069@nixpkgs.nixlore.dev>
In-Reply-To: <536604@nixpkgs.nixlore.dev>
References: <536604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536604#pullrequestreview-4603141069
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The finalAttrs support looks good, but current patch changes two existing behaviors: default phases now let upstream make run, and doCheck can no longer be disabled when checkPhase is set.
