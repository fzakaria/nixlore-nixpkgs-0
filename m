From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich-machine-learning: relax pillow dependency
Date: Sun, 01 Nov 2026 20:08:43 +0000
Message-ID: <581895.r5729986090@nixpkgs.nixlore.dev>
In-Reply-To: <581895@nixpkgs.nixlore.dev>
References: <581895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581895#pullrequestreview-5729986090
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/immich-app/immich/pull/32621

Upstream did the bump recently and it has no code changes, so this LGTM. We should remember to revert this PR when we update to 3.4.0.

I'm still building locally, should take ~30-60 min since a few big dependencies aren't cached given this is staging, but I don't see why the build would fail
