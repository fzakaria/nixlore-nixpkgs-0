From: "YongDo-Hyun" <YongDo-Hyun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add ProjT Launcher
Date: Wed, 19 Nov 2025 21:00:43 +0000
Message-ID: <463237.c3554614701@nixpkgs.nixlore.dev>
In-Reply-To: <463237@nixpkgs.nixlore.dev>
References: <463237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463237#issuecomment-3554614701
X-GitHub-Login: YongDo-Hyun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Why did you mark in your PR description that you ran core/lib tests? This does not affect those parts of the code, and would be irrelevant for this PR.
> > > Also, from looking at build logs, the upstream repository's only changes are updating the branding. I don't see any technical changes that would make this compelling to include in nixpkgs at this time. We don't have to include every single piece of software, and I'm also hesitant to package software whose first release was just 3 days ago(at the time of writing) and that does not have a practical technical benefit to being used over the original upstream project.
> > 
> > 
> > I apologize for overlooking the removal of these dependencies from the Nix package; my focus was divided while working on package definitions for other managers like Arch Linux User Repository. I have committed a fix to immediately clean up the relevant dependencies.
> 
> Was this LLM-generated? This does not answer at all the question I asked. Please re-read my questions and answer them.

Hello, first of all, I'd like to start by apologizing. The PR description error confused me, and I carelessly marked it incorrectly. I'm trying to access many package managers and am solely responsible for this project. I understand and agree with your hesitation about adding a project that's only three days old. I'd like to say that I released the first version just to lay the groundwork, but the vision for this project is to build from the ground up to make it more useful and easier for everyone to develop. I've immediately corrected the error in the PR, and I apologize for causing you so much trouble. Regarding the LLM, I'm a student and very busy, so my time is limited and my social skills aren't that great, so I'm using it for support.
