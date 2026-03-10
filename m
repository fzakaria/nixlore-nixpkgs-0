From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pi-coding-agent: init at 0.58.3
Date: Tue, 10 Mar 2026 22:13:27 +0000
Message-ID: <486230.r3925691416@nixpkgs.nixlore.dev>
In-Reply-To: <486230@nixpkgs.nixlore.dev>
References: <486230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486230#pullrequestreview-3925691416
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think we should add `ripgrep` as a runtime dependency, otherwise it downloads a pre-compiled binary of ripgrep from GitHub. Also the latest version of pi-mono is now 0.57.1.

I tested this PR with 0.57.1 and it seems to work, thank you for the packaging effort!
