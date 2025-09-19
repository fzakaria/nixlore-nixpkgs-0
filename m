From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libaom: 3.12.1 -> 3.13.1
Date: Fri, 19 Sep 2025 00:26:29 +0000
Message-ID: <441626.r3242400913@nixpkgs.nixlore.dev>
In-Reply-To: <441626@nixpkgs.nixlore.dev>
References: <441626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441626#pullrequestreview-3242400913
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

As with https://github.com/NixOS/nixpkgs/pull/407484, https://github.com/NixOS/nixpkgs/pull/431789, and https://github.com/NixOS/nixpkgs/pull/443290, the build fails due to outdated patches in less than a second.

Opening untested PRs like this discourages other people from handling the update, as it makes it appear that someone is already working on it. I believe it would also prevent @r-ryantm from attempting an update, which would otherwise [help surface the build failure](https://nixpkgs-update-logs.nix-community.org/libaom/2025-09-08.log).

Please do take a few minutes to test the build of an update before opening a PR for it. Otherwise, it’s more appropriate to open an update request issue.
