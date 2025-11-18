From: "paumr" <paumr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archi: 5.6.0 -> 5.7.0
Date: Tue, 18 Nov 2025 18:28:13 +0000
Message-ID: <458403.c3549028998@nixpkgs.nixlore.dev>
In-Reply-To: <458403@nixpkgs.nixlore.dev>
References: <458403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458403#issuecomment-3549028998
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I was about to comment - sadly the issue was locked.

In general, I have to say:

We've spent days fixing dependency issues (which also exist upstream), 
creating CI tests (to verify that no broken releases get shipped to NixOS), 
working around the changing update links (assuming this was caused by refactoring),
and diagnosing why the produced binaries are not reproducible (still ongoing).

Since upstream ( @Phillipus and @jbsarrodie ) do not seem to want Archi to be packaged I'll stop the efforts.
I'll create a PR to delete this package.
