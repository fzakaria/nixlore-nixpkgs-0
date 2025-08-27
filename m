From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.devShellTools.nixos: deprecate phases
Date: Wed, 27 Aug 2025 09:56:23 +0000
Message-ID: <435081.r3159132977@nixpkgs.nixlore.dev>
In-Reply-To: <435081@nixpkgs.nixlore.dev>
References: <435081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435081#pullrequestreview-3159132977
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The PR title (devShellTools) doesn't match the diff (mkShell), so maybe something went wrong here?

The diff itself is slightly risky. I don't expect many users to use `genericBuild` in their shell, but for those who do, this is completely breaking.
