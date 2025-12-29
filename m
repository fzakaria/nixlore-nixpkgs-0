From: "sinelaw" <sinelaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fresh-editor: init at 0.1.67
Date: Mon, 29 Dec 2025 23:05:30 +0000
Message-ID: <475139.c3697756594@nixpkgs.nixlore.dev>
In-Reply-To: <475139@nixpkgs.nixlore.dev>
References: <475139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475139#issuecomment-3697756594
X-GitHub-Login: sinelaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is only for the pre-packaged plugins. User plugins will be handled separately.

We need the pre-packaged plugins/ to reside in the same dir as the binary, so here:

❯ find result/
result/
result/bin
result/bin/fresh
result/share
result/share/fresh-editor
result/share/fresh-editor/plugins
result/share/fresh-editor/plugins/examples


it's better if 'fresh' was also in `result/share/fresh-editor`  and result/bin/fresh a symlink => result/share/fresh-editor/fresh

Is that possible to change?
