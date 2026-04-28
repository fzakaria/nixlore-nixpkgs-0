From: "NeverBehave" <NeverBehave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: fix incorrect changelogs
Date: Tue, 28 Apr 2026 07:35:20 +0000
Message-ID: <514132.c4333236725@nixpkgs.nixlore.dev>
In-Reply-To: <514132@nixpkgs.nixlore.dev>
References: <514132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514132#issuecomment-4333236725
X-GitHub-Login: NeverBehave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t believe it would be straightforward(without a headless browser) to create a fetchable changelog for these two commercial software.

Furthermore, I would like to emphasize that the expectation for these links to be verifiable through automated tools will occasionally result in false positives unless we have methods to circumvent or bypass them.

Many websites employ various techniques to combat AI bots, and unfortunately, this can hurt our legitimate cases. 

Not only commercial software, but open-source software also sometimes faces similar challenges. For instance, lore.kernel.org.

My $.02 would be treating this as warning if non-verifiable and fix it on ad-hoc basis.
