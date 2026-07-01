From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: add AGENTS.md and symlink CLAUDE.md
Date: Wed, 01 Jul 2026 11:44:31 +0000
Message-ID: <534657.r4608572415@nixpkgs.nixlore.dev>
In-Reply-To: <534657@nixpkgs.nixlore.dev>
References: <534657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534657#pullrequestreview-4608572415
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> The only reasonable `AGENTS.md` file is:
> 
> > Get the hell out of here.

@wolfgangwalther I'm not sure I'd want to have your version (it likely wouldn't stop LLMs, or have any impact on them), but even if it did, and that was my goal, I'd want it in the CONTRIBUTING.md that these get redirected to.

That way I'd stop them in a way that was DRY and with a single source of "get the hell out of here".

Right now, if what this does is force the LLMs to read the CONTRIBUTING.md before slobbing up the review queue, instead of **the base case of them not reading it**, then that's a net positive whether you're for or against LLMs. 

Right? And then the battle against LLMs in general is likely won elsewhere than this PR.

Reviewed-by: cafkafk <cafkafk@users.noreply.github.com>
