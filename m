From: "moonpiedumplings" <moonpiedumplings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarto: fix 519484, but it will break when pandoc updates past 3.8
Date: Sun, 30 Aug 2026 04:52:13 +0000
Message-ID: <554473.c5466785565@nixpkgs.nixlore.dev>
In-Reply-To: <554473@nixpkgs.nixlore.dev>
References: <554473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554473#issuecomment-5466785565
X-GitHub-Login: moonpiedumplings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh I see, if I force push it closes. And it doesn't let me reopen if I force push. Although this makes sense, I don't understand how I'm supposed to rename the commit if I don't do an amend commit?

Also, it looks like this doesn't work anymore since lib.versions.versionsOlder got moved to just lib.versionOlder?

I have just made another branch and recreated it and redone it, and I am going to open another pull request.
