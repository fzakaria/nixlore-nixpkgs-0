From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] claude-code: 2.1.17 -> 2.1.19
Date: Tue, 27 Jan 2026 05:29:16 +0000
Message-ID: <483708.rc2730314215@nixpkgs.nixlore.dev>
In-Reply-To: <483708.rc2727521325@nixpkgs.nixlore.dev>
References: <483708@nixpkgs.nixlore.dev> <483708.rc2727521325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483708#discussion_r2730314215
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix

FYI, this is still an issue, the shebang in `~/.claude/chrome/chrome-native-host` was changed to `#!/bin/sh` from `#!/bin/bash`, which is why the patch was throwing the warning. So this should not have been deleted, it should have been updated to reflect that.
