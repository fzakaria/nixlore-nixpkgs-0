From: "pathob" <pathob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extension-anthropic-claude-code Use nix version of claude-cli instead of dynamically-linked bundled version
Date: Tue, 13 Jan 2026 09:51:03 +0000
Message-ID: <479510.c3743301460@nixpkgs.nixlore.dev>
In-Reply-To: <479510@nixpkgs.nixlore.dev>
References: <479510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479510#issuecomment-3743301460
X-GitHub-Login: pathob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like there is another PR with these changes using version 2.1.3 (current is 2.1.5) #478565
> 
> I didn't see that when I created this one. Feel free to close.

If master is on 2.1.5 already, the merge of my PR will use that version also. Your PR does not clean up the potentially bundled .exe
