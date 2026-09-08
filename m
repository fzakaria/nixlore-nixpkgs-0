From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: helix: grammarsOverlay contains things that when overwritten causes build faliures
Date: Tue, 08 Sep 2026 05:54:01 +0000
Message-ID: <561113.c5579995645@nixpkgs.nixlore.dev>
In-Reply-To: <561113@nixpkgs.nixlore.dev>
References: <561113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/561113#issuecomment-5579995645
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if this stuff was merged with the option inside the module rather than being a default argument

I thought about this too. But then it's likely that you will need an extra arg to remove some of the default grammars in the overlay since merging cant do that.
