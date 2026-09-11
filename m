From: "r0chd" <r0chd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-greeter: make package more configurable
Date: Fri, 11 Sep 2026 06:59:44 +0000
Message-ID: <561454.c5630712453@nixpkgs.nixlore.dev>
In-Reply-To: <561454@nixpkgs.nixlore.dev>
References: <561454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561454#issuecomment-5630712453
X-GitHub-Login: r0chd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a reason why you closed this PR? 

There's currently an issue in cosmic-greeter where it refuses to compile if you disable the logind feature, I opened a PR to upstream which was accepted and I'm currently waiting for next release to reopen this change
