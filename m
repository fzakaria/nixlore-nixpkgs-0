From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pymupdf: disable tests that fail on Darwin, adopt
Date: Fri, 28 Nov 2025 22:00:23 +0000
Message-ID: <466035.c3590606127@nixpkgs.nixlore.dev>
In-Reply-To: <466035@nixpkgs.nixlore.dev>
References: <466035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466035#issuecomment-3590606127
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the review. 

> Don't expect anyone to know what Trace/BPT trap means without investigating, so I would still improve that comment.

Do you have a suggestion? I'm quoting the literal error (which Darwin devs are familiar with) so someone can search for that string when they encounter it.

> Optional: Also, contacting upsteam and linking that here, would be useful.

An ordinary Python build works, but not in nixpkgs due to restrictions around access to GUI actions in a non-GUI environment (under Darwin). This is a failure we see pretty often in Darwin builds. 

In other words, I don't have anything useful to send upstream. 🤷🏻‍♀️
