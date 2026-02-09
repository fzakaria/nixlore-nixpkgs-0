From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm-language-tools: VS Code ext in update script
Date: Mon, 09 Feb 2026 22:19:47 +0000
Message-ID: <476372.c3874171443@nixpkgs.nixlore.dev>
In-Reply-To: <476372@nixpkgs.nixlore.dev>
References: <476372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476372#issuecomment-3874171443
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, I think that's true if the bot has some default behavior for the extension. But iiuc that's not the case, so it'll never run for just the extension; that means the only update script that'll run is this one which includes both.

It could be the case that I'm mistaken and there is some default update script that applies to all VS Code extensions in Nixpkgs without special configuration; in that case I'm guessing I'd need to modify the VS Code extension package definition to disable that.
