From: "djkey" <djkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia, nvidia-x11: fix suspend-then-hibernate and hybrid-sleep when kernelSuspendNotifier is disabled
Date: Wed, 25 Nov 2026 16:07:52 +0000
Message-ID: <592513.c7167619684@nixpkgs.nixlore.dev>
In-Reply-To: <592513@nixpkgs.nixlore.dev>
References: <592513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592513#issuecomment-7167619684
X-GitHub-Login: djkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could try doing this without an agent at all, but I’ll have a hard time formulating my thoughts clearly in English so that you can easily understand what’s actually written—regular translators don’t do a great job translating technical context.

I also have an architectural question: while I was working on this, I accumulated quite a few other changes related to the sleep/hibernation chain (and related hardware behavior). I planned to submit them separately as small, atomic PRs so that the logic of each specific fix wouldn’t get lost during the review.

Could you let me know if I’m on the right track with this atomic approach, or would it be more convenient for you to combine all the related sleep-related changes into one large PR?
