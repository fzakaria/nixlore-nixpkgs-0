From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.grad-cam: fix build
Date: Sat, 31 Oct 2026 18:08:49 +0000
Message-ID: <581451.r5724205653@nixpkgs.nixlore.dev>
In-Reply-To: <581451@nixpkgs.nixlore.dev>
References: <581451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581451#pullrequestreview-5724205653
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It appears the canonical PyPI package name is still `grad-cam`, but the actual file for download has changed to be of form `...grad_cam...`?

Not sure if that really justifies changing the pname here? (Also, we might want to change to use the GitHub source with all the recent PyPI build compromises.)

Reviewed-by: bcdarwin <bcdarwin@users.noreply.github.com>
