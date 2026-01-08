From: "nikore" <nikore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zx: pin nodejs to nodejs_22
Date: Thu, 08 Jan 2026 21:28:50 +0000
Message-ID: <477321.c3725908416@nixpkgs.nixlore.dev>
In-Reply-To: <477321@nixpkgs.nixlore.dev>
References: <477321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477321#issuecomment-3725908416
X-GitHub-Login: nikore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @nikore Thank you for picking this up (and thank you for your first contribution! 🎉 )! Looking at [similar recent issues](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue%20created%3A%3E%3D2025-12-31%20created%3A%3C%3D2026-01-08%20%22npm%22%20%22warn%22%20%22Unknown%20env%20config%22) that does seem the way to go right now!
> 
> To preface my request: let me be clear that, afaict, the PR title does not "violate" any of the conventions, but it's common (conventional? 🙃) for the PR title to follow the same conventions as commits; with that, following the [commit conventions for `pkgs`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions), may I kindly ask you to
> 
>     * edit the PR title to also follow the commit conventions (`zx: ...`), ideally the same as the (single) commit message;
> 
>     * (**nitpicky** suggestion) that both the PR title and the commit **title** (first line) are explicit about the Node.js version this change pins, i.e. something like `zx: pin nodejs to nodejs_22` (following the other pull requests [fixing similar issues](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue%20linked%3Apr%20created%3A%3E%3D2025-12-31%20created%3A%3C%3D2026-01-08%20%22npm%22%20%22warn%22%20%22Unknown%20env%20config%22)). We're rapidly approaching the 1M commits mark, so when `git blame`ing/`git log`ging it's easier to grasp the implications at a first glance. The commit message body (and PR body) can add more detail/context on the build failure, including a `Fixes #477245.` line (which causes both to be linked + auto-close the issue when the PR is merged).
> 
> 
> I apologize if this feels "nitpicky" (in some ways, it is), but it's helpful to keep it manageable. Also, sorry for only seeing this right now, really appreciate you looking into this (and fixing it)!

It's no problem, every project has their own rules/best practices. I appreciate taking the time to review the PR and tell me how to improve it. 

I believe I have fixed both of the issues, as well as rebased it on latest master.
