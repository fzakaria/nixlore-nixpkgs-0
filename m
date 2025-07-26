From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: 0.105.1 -> 0.106.1
Date: Sat, 26 Jul 2025 13:32:19 +0000
Message-ID: <427953.c3121856856@nixpkgs.nixlore.dev>
In-Reply-To: <427953@nixpkgs.nixlore.dev>
References: <427953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427953#issuecomment-3121856856
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi! I'm very new to nixos. I don't see any failure in the CI. It says there is a conflict, but it is not maked, or I cannot see it. Is there anything I could do to help?

Basically this is a bit weird on GitHub, that merge conflicts are only shown on the website, for people who have write permission on a PR, so basically the author and anyone who has merge rights.
Afaik the simplest way to see, what the actual conflicts are, is to checkout the PR locally (i.e. with `gh pr checkout 427953` in your local clone of `nixpkgs`) and rebase onto `master`.
Technically you could open a PR to the authors fork, but in this case that is most certainly not doing much to speed things up.

If you want to make use of nushell 0.106.0 immediately, I can recommend you to learn how to overlay the package with the patch of the PR. There are several ways how you could approach this, so I recommend asking your favorite searchengine or LLM agent on the topic, also iirc youtuber vimjoyer had a video on this.
