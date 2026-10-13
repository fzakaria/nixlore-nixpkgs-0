From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] emacs: patch CVE-2026-108976
Date: Tue, 13 Oct 2026 15:10:03 +0000
Message-ID: <573455.c6148707088@nixpkgs.nixlore.dev>
In-Reply-To: <573455@nixpkgs.nixlore.dev>
References: <573455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573455#issuecomment-6148707088
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And yet, from the point of view of Git, the context is the same, that's why cherry-picking the commit applied cleanly.

At any rate, this particular commit is short lived; once Emacs 31.2 is released, it will be dropped. I don't think the difference matters much in this case.

I’d argue that merging it sooner rather than later might be desirable, since it allows the users of the release branch to benefit from its protection.
