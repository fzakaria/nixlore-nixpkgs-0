From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.mkTmuxPlugin: enable strictDeps
Date: Tue, 10 Feb 2026 17:02:30 +0000
Message-ID: <484230.c3879409094@nixpkgs.nixlore.dev>
In-Reply-To: <484230@nixpkgs.nixlore.dev>
References: <484230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484230#issuecomment-3879409094
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke the `onedark-theme` plugin for me because the `#!/bin/bash` shebang isn't replaced anymore. For now I've manually added `bashNonInteractive` to `buildInputs` which seems to fix the problem. I don't know how many other plugins are affected by this.
