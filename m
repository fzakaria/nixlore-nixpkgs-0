From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/merge: add hint about stuck GitHub
Date: Fri, 07 Nov 2025 11:13:35 +0000
Message-ID: <459122.c3501938751@nixpkgs.nixlore.dev>
In-Reply-To: <459122@nixpkgs.nixlore.dev>
References: <459122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459122#issuecomment-3501938751
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the wording is fine as-is, but if we were to investigate exactly which events are effective here we could give a few alternative examples that authors can also use.
> 
> E.g. does a comment-only review also work?

I tested:
- regular comments don't work
- review comments (without approval) do work

I did not test "requesting changes" reviews for obvious reasons :)
