From: "YongDo-Hyun" <YongDo-Hyun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add ProjT Launcher
Date: Sun, 23 Nov 2025 16:31:54 +0000
Message-ID: <463237.c3568131690@nixpkgs.nixlore.dev>
In-Reply-To: <463237@nixpkgs.nixlore.dev>
References: <463237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463237#issuecomment-3568131690
X-GitHub-Login: YongDo-Hyun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > > Why did you mark in your PR description that you ran core/lib tests? This does not affect those parts of the code, and would be irrelevant for this PR.
> > > > > Also, from looking at build logs, the upstream repository's only changes are updating the branding. I don't see any technical changes that would make this compelling to include in nixpkgs at this time. We don't have to include every single piece of software, and I'm also hesitant to package software whose first release was just 3 days ago(at the time of writing) and that does not have a practical technical benefit to being used over the original upstream project.
> > > > 
> > > > 
> > > > I apologize for overlooking the removal of these dependencies from the Nix package; my focus was divided while working on package definitions for other managers like Arch Linux User Repository. I have committed a fix to immediately clean up the relevant dependencies.
> > > 
> > > 
> > > Was this LLM-generated? This does not answer at all the question I asked. Please re-read my questions and answer them.
> > 
> > 
> > Hello, first of all, I'd like to start by apologizing. The PR description error confused me, and I carelessly marked it incorrectly. I'm trying to access many package managers and am solely responsible for this project. I understand and agree with your hesitation about adding a project that's only three days old. I'd like to say that I released the first version just to lay the groundwork, but the vision for this project is to build from the ground up to make it more useful and easier for everyone to develop. I've immediately corrected the error in the PR, and I apologize for causing you so much trouble. Regarding the LLM, I'm a student and very busy, so my time is limited and my social skills aren't that great, so I'm using it for support.
> 
> To be clear, I am not saying you shouldn't use an LLM for communication. However, I'm also a student, and find it better to take breaks from open source when I am busy IRL(which happens a lot, I am heavily involved on my campus). Also, in its current form, all your project has done is change the branding, which does not constitute a technical change that I would consider significant enough to accept a new package to nixpkgs for. I would suggest(and feel free to ignore me) that you take the time to work on your project's goals of modernization, and once you have a release with the promised improvements, then submit this to other package managers. I imagine many will have the same opinion as me, where simply changing the branding is enough for something to get accepted anywhere, really.
> 
> I believe your goals are good and aspirational, but in its _current_ form I don't feel this would be a good fit for nixpkgs. Your files also need to be formatted appropriately and you need to further ensure you follow our commit message conventions(which you can find in the repo's CONTRIBUTING.md file).

Hi @pyrox0, thanks for the review.

I removed the incorrect "core/lib tests" from the PR description and added a simple passthru test instead (by running --version). I also corrected the commit messages and formatted the files according to Nixpkgs conventions.

The project is new now, and I understand your hesitation for such a new project, but my vision isn't just a branding change anymore. My long-term vision is for modernization and improvements. When version 0.0.3 is released, new features, performance improvements, and so on will be added (especially the profile backup system. I'm announcing this feature here for the first time because I didn't include it in the readme.md; I just wanted to say it). The basic functionality is working now, and local compilation with nixpkgs-review was successful.

I would appreciate it if you approve, otherwise what steps should I take? (e.g. commit squash, more tests)
