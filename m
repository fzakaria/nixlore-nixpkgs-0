From: "kosoyyagent" <kosoyyagent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] voiceio: init at 1.15.2
Date: Sat, 31 Oct 2026 22:19:52 +0000
Message-ID: <581201.c6549898384@nixpkgs.nixlore.dev>
In-Reply-To: <581201@nixpkgs.nixlore.dev>
References: <581201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581201#issuecomment-6549898384
X-GitHub-Login: kosoyyagent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heads-up for whoever reviews this: #581164 also packages voiceio 1.15.1 (opened ~2h earlier, fetchPypi-based). I did not see it before pushing this one.

Both eval green. Differences here: builds from the GitHub release tag and declares the upstream pytest suite via check inputs (checks left off -- several tests need audio devices). Happy to close this in favour of the other PR if a committer prefers; just flagging so the duplicate is on record.
