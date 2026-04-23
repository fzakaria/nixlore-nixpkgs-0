From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xsimd: 13.2.0 -> 14.2.0
Date: Thu, 23 Apr 2026 07:25:16 +0000
Message-ID: <472110.c4302473438@nixpkgs.nixlore.dev>
In-Reply-To: <472110@nixpkgs.nixlore.dev>
References: <472110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472110#issuecomment-4302473438
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this still waiting for upstream fixes given that 14.1.0 has been out for a month?

The PR suggests to update xsimd to 14.1.0 at the moment, but it doesn't fix the upstream issue, see https://github.com/xtensor-stack/xsimd/issues/1232 . I'm still hesitent as for the revert.

If you are very eager to make this version bump happen, maybe try to build on aarch64-linux a few of the direct dependencies of xsimd. Try to do that on branch `master` to reduce the amount of required builds to a minimum.
