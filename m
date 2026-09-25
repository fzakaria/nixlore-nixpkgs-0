From: "DaVinci42" <DaVinci42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] changedetection-io: qualify Playwright container image
Date: Fri, 25 Sep 2026 09:52:11 +0000
Message-ID: <561219.c5830397693@nixpkgs.nixlore.dev>
In-Reply-To: <561219@nixpkgs.nixlore.dev>
References: <561219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561219#issuecomment-5830397693
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Thanks, updated PR desc with following content:
> 
> It should be in the commit description
> 
> > In the case of LLM‐based AI tooling used for commits, this must be in the form of an Assisted-by: Git commit trailer, including at least the tool name and the primary model name and version used for the contribution. A Co-authored-by: trailer does not satisfy this policy.

Yes, it says 
> In the case of LLM-based AI tooling used for commits.

In this PR, AI was used only to refine the PR description, not to generate the code changes or commit message, and that use is disclosed in the description.

The policy also says:

> Any adequate form of disclosure is permitted for other kinds of tooling and contribution. Pull request summaries and review comments must be disclosed separately to commits.

My understanding is that disclosure in the PR description satisfies the policy in this case, without requiring an `Assisted-by:` commit trailer.
