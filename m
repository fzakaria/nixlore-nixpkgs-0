From: "cascornelissen" <cascornelissen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencode: bun segfaults in wsl2
Date: Wed, 20 May 2026 21:01:48 +0000
Message-ID: <520383.c4502601971@nixpkgs.nixlore.dev>
In-Reply-To: <520383@nixpkgs.nixlore.dev>
References: <520383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520383#issuecomment-4502601971
X-GitHub-Login: cascornelissen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These all actually seem to work, hoping that helps? 😅 

*  `npm exec opencode-ai@1.15.5` (current latest)
*  `npm exec opencode-ai@1.15.0`
*  `npm exec opencode-ai@1.14.48`
* `bunx opencode-ai@1.14.48`

I'm investigating a little further, if it's of major help I can verify on macOS as well but my gut feeling is saying it's a WSL2-related issue.
