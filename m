From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rstudio
Date: Sun, 25 Jan 2026 11:05:39 +0000
Message-ID: <475882.c3796444781@nixpkgs.nixlore.dev>
In-Reply-To: <475882@nixpkgs.nixlore.dev>
References: <475882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475882#issuecomment-3796444781
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait, I might be mistaken. Let me look into it a bit more.

Edit: seems like rstudio is not cached on `release-25.11` which usually indicates that it's broken.
But the thing is: nodejs was never bumped to nodejs_24 on that branch... so it probably is a different issue.
