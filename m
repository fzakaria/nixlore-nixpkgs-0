From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm-language-tools: VS Code ext in update script
Date: Tue, 17 Feb 2026 13:37:18 +0000
Message-ID: <476372.c3914751194@nixpkgs.nixlore.dev>
In-Reply-To: <476372@nixpkgs.nixlore.dev>
References: <476372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476372#issuecomment-3914751194
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose, or you could rework the solution here to be more generic and simply reuse the updateScript in both packages (via something like `passthru.updateScript = wasm-language-tools.passthru.updateScript` in the vscode extension)
