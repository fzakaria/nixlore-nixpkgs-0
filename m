From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: basedpyright
Date: Wed, 08 Oct 2025 16:53:55 +0000
Message-ID: <449891.c3382442466@nixpkgs.nixlore.dev>
In-Reply-To: <449891@nixpkgs.nixlore.dev>
References: <449891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449891#issuecomment-3382442466
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the same issue as https://github.com/NixOS/nixpkgs/pull/449120 and https://github.com/NixOS/nixpkgs/issues/449650. The fix @xiaoxiangmoe added for the `vsce` package is the proper fix. We can't do much until upstream drops keytar for VS Code extension signing (we'd need a lot of source patching to remove it ourselves).
