From: "thetayloredman" <thetayloredman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] various: fix builds and unbreak on darwin
Date: Sun, 01 Nov 2026 20:50:24 +0000
Message-ID: <581583.c6563703013@nixpkgs.nixlore.dev>
In-Reply-To: <581583@nixpkgs.nixlore.dev>
References: <581583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581583#issuecomment-6563703013
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iedame: Understandable, I'll split this PR up if that's desirable. I wanted to strike a balance of not creating 50 PRs, whilst not making it too much to review, and I'll admit I'm not too sure where the best line there is.

On force pushing: is that not the norm in nixpkgs? I was of the impression that PRs were expected to have commits squashed up and such regularly. If that makes things harder to review, please point me in the right direction, as my goal isn't to make things hard :)


In the meantime, I'm running a build currently to see how many of the "broken on hydra since X" still build when reverted (wrt the discussion above)
