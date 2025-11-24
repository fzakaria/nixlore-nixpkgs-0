From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet10: bootstrap sdk and deps.json are still referencing rc2 assets
Date: Mon, 24 Nov 2025 16:12:41 +0000
Message-ID: <464573.c3571589422@nixpkgs.nixlore.dev>
In-Reply-To: <464573@nixpkgs.nixlore.dev>
References: <464573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464573#issuecomment-3571589422
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is expected.  The bootstrap SDK is only used to build the stage0 package.  Neither the stage0 or stage1 packages are -rc2.
