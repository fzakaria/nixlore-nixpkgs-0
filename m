From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: discourage style reviews not based on written rules
Date: Fri, 26 Sep 2025 00:18:41 +0000
Message-ID: <445898.c3336321988@nixpkgs.nixlore.dev>
In-Reply-To: <445898@nixpkgs.nixlore.dev>
References: <445898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445898#issuecomment-3336321988
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the general idea of this but am concerned about the potential for this to be interpreted in bad faith as "reviewers should not comment on style changes I make" in order to try to get away with things like bundling unrelated style changes with behavioral changes, and it leaves space for a series of PRs that do nothing other than change something from style X to style Y to style X to style Y and so on. Maybe this case can be clarified away somehow?

(Personally I think that "The purpose of this is [...] to avoid churn as contributors with different style preferences undo each other's changes" clearly addresses these kinds of situations by giving reviewers license to tell authors not to make needless style changes, but I'm not sure how widely agreeable that is.)
