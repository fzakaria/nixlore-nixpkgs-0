From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Thu, 07 May 2026 16:53:27 +0000
Message-ID: <514876.r4239291678@nixpkgs.nixlore.dev>
In-Reply-To: <514876@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#pullrequestreview-4239291678
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I just got through all of Macaulay2's dependencies added by this PR.

Lots of suggestions, some more important than others.

Notably:
- Please try using `autoreconfHook` where appropriate. (Unless I'm missing something this is preferred to running `autogen.sh` and friends manually.)
- Please specify `mainProgram` where appropriate.
- We want to be running unit tests if they are included upstream.

I'll have a look at Macaulay2 proper now but I wanted to get these comments in since it's already quite a bit of feedback.
