From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Mon, 30 Mar 2026 08:31:07 +0000
Message-ID: <497465.c4153227555@nixpkgs.nixlore.dev>
In-Reply-To: <497465@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#issuecomment-4153227555
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addressed the latest review feedback in the existing single commit.

Changes included:
- add `versionCheckHook` install check for `t3code --version`
- switch the `node-gyp` Python input to `python3Minimal` and verify it builds
- remove `(Alpha)` from the desktop metadata
- simplify the repeated shell lists and completion generation without changing behavior

The branch is still a single commit; I force-pushed the amended commit just now.
