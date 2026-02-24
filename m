From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] update netbird server modules
Date: Tue, 24 Feb 2026 12:44:37 +0000
Message-ID: <487367.c3951522865@nixpkgs.nixlore.dev>
In-Reply-To: <487367@nixpkgs.nixlore.dev>
References: <487367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487367#issuecomment-3951522865
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was about to actually take the time and review this insanely huge, single commit PR when I found my name in there.

I don't know what happened but I strongly think you took my PR piped it through your LLM of choice and then posted it. I'm not generally against the usage of LLM however when it's this obvious I would have liked at least a notice.

Anyway what I am really against is setting me as a maintainer without asking, or even notifying me. Please do not do that. As I've stated in the other netbird PR I am not interested in maintaining it anymore.

If you actually want to adopt/modernize the netbird module:
- add yourself as a maintainer
- split up this PR into multiple smaller commits
- minimize the change
	I haven't completely read everything but from skimming it seems to contain a lot of unnecessary option declarations and other things that just blow up the changeset.
