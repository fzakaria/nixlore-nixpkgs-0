From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miracle-wm: 0.6.2-unstable-2025-08-27 -> 0.7.0
Date: Thu, 04 Sep 2025 21:50:16 +0000
Message-ID: <440086.r3187358075@nixpkgs.nixlore.dev>
In-Reply-To: <440086@nixpkgs.nixlore.dev>
References: <440086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440086#pullrequestreview-3187358075
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please change the `passthru.updateScript` from `unstableGitUpdater` to `gitUpdater`, and the `tagPrefix` argument to `rev-prefix` - [as was done for the previous bump from an unstable rev to a full tag](https://github.com/NixOS/nixpkgs/commit/ec9bf3ef08634282dda45235c6c1ba4ff714dc3e). Otherwise, there might be no further automatic updates, since `unstableGitUpdater` does not handle `src.tag`.
