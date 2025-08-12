From: "Kyesarri" <Kyesarri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ulauncher: dependency on webkitgtk_4 gives insecure dependency warning
Date: Tue, 12 Aug 2025 00:18:42 +0000
Message-ID: <430262.c3177273227@nixpkgs.nixlore.dev>
In-Reply-To: <430262@nixpkgs.nixlore.dev>
References: <430262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430262#issuecomment-3177273227
X-GitHub-Login: Kyesarri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package will need to be bumped to the new v6 tree, v5 (which nixpkgs is using) has ceased development.

Workaround: Ulauncher has a flake in their repo for v6.

From the folks behind Ulauncher:

⚠️ This is the branch for the unreleased https://github.com/Ulauncher/Ulauncher/issues/869 release. If you want the v5 branch version, go [here](https://github.com/Ulauncher/Ulauncher/tree/v5).

We are currently working on Ulauncher v6, which is a huge rewrite. Until then we're only supporting the existing functionality in v5. No new features or improvements.

We are making pre-releases for Ulauncher 6, but the new extension API is not yet 100% set and further major changes may come.
