From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ohsome-planet: init at 1.1.0
Date: Tue, 19 Aug 2025 11:25:37 +0000
Message-ID: <433363.c3200353205@nixpkgs.nixlore.dev>
In-Reply-To: <433363@nixpkgs.nixlore.dev>
References: <433363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433363#issuecomment-3200353205
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've dismissed my review,[^1] as I no longer wish to have anything to do with a PR whose author openly insults me for having concerns about Nixpkgs' future maintainability. My intention was never to insult you, and I am sorry if you felt like my tone was hostile, but I don't see how that justifies your comments.

My concerns were not about the quality of your initial code - that's what the review process is for: to improve derivations until they're ready for merge. My issue with your approach is that you outsourced the necessary knowledge to package software in Nixpkgs to an LLM, and thus did not learn the necessary skills to maintain this software for the 25.11 NixOS release cycle. Merging this would thus add another unmaintained package to NixOS.

Maintaining software in Nixpkgs isn't something that can be done entirely by LLMs. You can ask them to write code if you're unsure about your own abilities, and [there is no issue with that](https://www.github.com/NixOS/nixpkgs/pull/433364). What is not okay is bypassing the need to learn our processes yourself and thus being completely clueless when the time comes to actually maintain a package. I was insistent that you read our documentation because I want you to be able to take on the responsibilities of a package maintainer.

The responsibilities given to package maintainers in Nixpkgs also generate trust. We trust that maintainers have the skills necessary to test, update and alter their packages when necessary. This means having knowledge of our guidelines and requirements, as well as the communications skills and patience to deal with the thousands of other contributors in Nixpkgs. I truly hope another committer who has had a better upbringing and/or is less stupid can spare the time to take a look at this PR, and I hope that if they do, you've reflected on this incident and have a more civil time with them.

[^1]: PS: I wrote another message, but apparently GitHub does not save or display reasons for self-dismissals, so that was lost to time.
