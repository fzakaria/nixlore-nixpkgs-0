From: "fk29g" <fk29g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] injectd: init at 1.0.0
Date: Wed, 11 Nov 2026 23:25:10 +0000
Message-ID: <586414.r5866689448@nixpkgs.nixlore.dev>
In-Reply-To: <586414@nixpkgs.nixlore.dev>
References: <586414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586414#pullrequestreview-5866689448
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I switched from arch to nix right in the middle of writing this tool,
> so a lot of old FHS habits stay with me.

Yeah, I get that, all good.

> I went ahead and sorted out all those issues in a `v1.0.1` release and
> pushed the update here

The package definition LGTM now. Please squash the update commit
(73f62a9) into the initial one (097c8a9), though.

> (I should disclose that I did use some help from gemma to work through
> these fixes and get the nix packaging right.)

In that case the affected commits on here should have an Assisted-By
trailer. See the AI policy [0] for details.

> Regarding the package itself... I know it doesn't really have any
> serious functional purpose and is mostly just for fun

Oh yeah, I don't consider that an issue whatsoever. I honestly think
your idea is neat :) Tools like `lolcat` or `cowsay` fall into a similar
category in my opinion and are also included in nixpkgs.

> Does your note about the 9 commits and project age mean it's pretty
> much a nogo for nixpkgs right now?

I don't think there is a clear consensus among the community, I was
mostly giving my personal feel and referring to the 'Quick Start to
Adding a Package' [1].

In particular:

> We don't want to include projects that are too immature or are going
> to be abandoned immediately.
 
And:

> Many upstream developers submit their own projects for inclusion in
> Nixpkgs. While these PRs are welcomed, this is often a sign that the
> package doesn't yet meet the userbase requirements. Consider waiting
> for another user of your project to submit it instead.

I personally don't consider the 'waiting for another user to submit your
project' part a hard requirement, but having at least one or two people
showing their interest in this PR probably makes sense, considering that
your project is so new.

> I'd like to know if I can reopen the request when the project matures
> or gains traction.

Yeah, of course.

[0]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[1]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package
