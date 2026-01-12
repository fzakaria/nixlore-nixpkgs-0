From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins: update on 2026-01-10
Date: Mon, 12 Jan 2026 20:30:08 +0000
Message-ID: <478852.c3740369014@nixpkgs.nixlore.dev>
In-Reply-To: <478852@nixpkgs.nixlore.dev>
References: <478852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478852#issuecomment-3740369014
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`vscode-diff-nvim` got deprecated in favor of `codediff-nvim` (new name), but the generated package was not renamed; now, trying to use the new name throws as package doesn't exist, and by the old name throws with:
```
error: Alias vscode-diff-nvim is still in vim-plugins
```
