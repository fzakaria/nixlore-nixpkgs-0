From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: ban most LLM prose
Date: Tue, 03 Nov 2026 23:26:39 +0000
Message-ID: <581542.c6618104750@nixpkgs.nixlore.dev>
In-Reply-To: <581542@nixpkgs.nixlore.dev>
References: <581542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581542#issuecomment-6618104750
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As an analysis to run the policy as an example... should this PR be banned: https://github.com/NixOS/nixpkgs/pull/582387 ?

As pointed out in the thread, that "byte-identical" in the comment description was a word written by Claude and copy-pasted. But notice how that call-out didn't derail the discussion; we proceeded to work towards further improvements. The initial idea was something I came up with, running it through AI found another optimization I didn't see at first and helped test+verify correctness, saving me time+toil. Then I used AI to write a first draft commit message. I fixed up a bit, but didn't concern myself with trying to hide claude-isms. Should we instead say that the commit message is forbidden just because it contains a "forbidden phrase"? Close the PR and hope someone re-opens?

Disclosure is better than trying to force people into concealment or avoidance. Let's find ways to [reduce toil](https://nixos.org/governance/#community-values-automation). Are there dangers, sure... but hard bans go too far and encourage nit-picking and premature dismissal.

@rhendric: Regarding the asymmetry of spam: totally valid point. We are now in an era where that asymmetry quite large. I don't know exactly how to prevent that asymmetry, and we don't have to just accept it as-is - but a blanket ban while waiting for a better solution doesn't seem to help us find that better solution.
