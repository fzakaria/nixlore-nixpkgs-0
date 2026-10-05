From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: 5.6.0 -> 5.6.1
Date: Mon, 05 Oct 2026 11:42:08 +0000
Message-ID: <558358.c5993725020@nixpkgs.nixlore.dev>
In-Reply-To: <558358@nixpkgs.nixlore.dev>
References: <558358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558358#issuecomment-5993725020
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot to skip the failing photoview package in my nixpkgs-review-gha run on Saturday. Based on what I see, Linux builds fine, but the Darwin build was canceled (due to the other failures) a few seconds before completion. Just to make sure, I'll check the build on aarch64-darwin once more.

Otherwise, version 5.6.2 has been released in the meantime: https://www.darktable.org/2026/10/darktable-5.6.2-released/
Since 5.6.1 and 5.6.2 are both bug fix releases, this bugfix PR has been quite long in the works and 5.6.1 appears to build fine on all platforms (assuming the Darwin review goes through), I'd say we go ahead and merge this PR and either I open an update PR for 5.6.2 or the bot manages to catch up in the meantime.
