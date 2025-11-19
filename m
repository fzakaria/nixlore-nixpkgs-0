From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell.{compiler,packages}.microhs: init at 0.15.4.0
Date: Wed, 19 Nov 2025 22:09:59 +0000
Message-ID: <460845.c3554825286@nixpkgs.nixlore.dev>
In-Reply-To: <460845@nixpkgs.nixlore.dev>
References: <460845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460845#issuecomment-3554825286
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the MicroHs repo, there are 15 tags/versions in the last 3 months. Keeping up with a version a week would be a significant maintenance burden, and eventually that number of extra derivations would noticeably affect evaluation and rebuild times.

When old versions of programming languages are supported in Nixpkgs, they tend to get removed when there is no further support (e.g. node.js < 20 is gone now). There doesn't seem to be any intention of support for the old MicroHs versions, so I think having just the latest version would be appropriate here.

> Perhaps we should check with upstream what the versioning policy is, if any?

It would make sense. I don't think a programming language with weekly breaking changes could ever be useful, but it would be useful to know if the intentions is for an occasional major version upgrade with breaking changes
