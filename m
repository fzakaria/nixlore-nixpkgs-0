From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nordvpn: init at 4.2.0 (package only)
Date: Sun, 05 Oct 2025 06:52:20 +0000
Message-ID: <439308.c3368803005@nixpkgs.nixlore.dev>
In-Reply-To: <439308@nixpkgs.nixlore.dev>
References: <439308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439308#issuecomment-3368803005
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey @different-error, I'm going to amplify @dotlambda's feedback: it's quite rude to resolve feedback threads before the feedback has been acted on. Much of the feedback in this PR has been "we can't check this in as-is; consider trying to do it another way" with different mechanisms. What it looks like from the various threads here is that you ran into issues with the suggestions then returned to what was initially proposed. I want to highlight that the most important part of the feedback was that what's currently proposed cannot be checked in. The suggestion is a helpful hint at something that might work. It's not the core of the feedback.

Thank you for your insight.

To clarify, I believe your conclusion arose from the discussions in [use patches](https://github.com/NixOS/nixpkgs/pull/439308#discussion_r2314574841) and [use overrideAttrs directly](https://github.com/NixOS/nixpkgs/pull/439308#discussion_r2328752460).

With regards to the former, I didn't *give up* here, instead I concluded that the reviewer (who had earlier claimed a lack of knowledge of Go and therefore Go derivatives) misunderstood something. I also found it annoying that the reviewer unresolved the thread without any comment (I initially couldn't distinguish the behavior from a UI bug).

With regards to the latter, I suggested using the existing change because it appeared that the OpenVPN package didn't behave as expected. I could rewrite the OpenVPN derivative locally, but that seemed overkill. To my surprise, the reviewer misinterpreted my suggestion as merging a broken PR (every commit so far in the PR builds and works as expected). Moreover, I did not conclude on my suggestion, I instead wished for guidance from someone more knowledgeable than me in this domain.

I do not intend to insult anyone here and I have gratitude towards everyone's contribution. I'd like to get this package merged for the end users, some of whom have waited since 2020 for it. Time to try again.
