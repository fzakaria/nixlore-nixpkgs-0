From: "sinelaw" <sinelaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fresh-editor: init at 0.1.67
Date: Mon, 29 Dec 2025 23:55:28 +0000
Message-ID: <475139.c3697829064@nixpkgs.nixlore.dev>
In-Reply-To: <475139@nixpkgs.nixlore.dev>
References: <475139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475139#issuecomment-3697829064
X-GitHub-Login: sinelaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > it's better if 'fresh' was also in `result/share/fresh-editor` and result/bin/fresh a symlink => result/share/fresh-editor/fresh
> > Is that possible to change?
> 
> No, do not violate the Filesystem Hierarchy Standard.

In that case we need to solve the problem of how to tell the binary where the plugins are.
