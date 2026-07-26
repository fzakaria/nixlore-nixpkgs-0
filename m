From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] glibc: read a per-DSO resolution-cache note (stat-storm #481620)
Date: Sun, 26 Jul 2026 16:51:13 +0000
Message-ID: <535735.c5084447323@nixpkgs.nixlore.dev>
In-Reply-To: <535735@nixpkgs.nixlore.dev>
References: <535735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535735#issuecomment-5084447323
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> as the original author of the changes in question here we are **very displeased** by this entire situation. we loathe our work being passed through plagiarism machinery without so much as a note that it would be taken up again being given, let alone an offer to work together to finally get this finished. the patchelf pr does not contain any attribution to us at all, unless you generously count a single line in the pr text that didn't even make it into the git log.

Hey, I was hoping you'd leave a comment and the work I've been doing to get this in!

You're very much invited to contribute to help ship this work, I've picked it up as you abandoned it so I assumed (sorry) you're not interested.

> we loathe our work being passed through plagiarism machinery

First definition of plagiarism: Plagiarism is the act of using another person's words, work, or ideas and pretending they are your own

I've co-authored you in the [nixpkgs commit](https://github.com/NixOS/nixpkgs/pull/535735/changes/81c05f45784c5f5304dd0474f1671407e9188cd6), you're credited in on [devenv blog post](https://devenv.sh/blog/2026/06/26/making-devenv-start-fast-and-the-whole-nixpkgs-with-it/#approach-3-a-per-dso-resolution-cache-in-an-elf-note) and [there's a Credits section on patchelf](https://github.com/NixOS/patchelf/pull/647) PR.

I have not co-authored patchelf commits, because I have completely rewritten them and as far as I'm aware that means it wouldn't be fair to tag you as an author of the code you didn't write.

I find it being accused of plagiarism quite a stretch, in none of the work I have pretended I came up with the idea.

I only care to get it merged into nixpkgs, and we will thanks to you. We already did for patchelf.

> we've wanted this for _years_, but ultimately abandoned it because the nixos community became too unhealthy for us to deal with. this pr, with the repeated attempts to undermine accountability in changes made here and to patchelf, deflecting criticism of the patchelf procedure as "not in scope" (despite being inextricably linked to this pr!), construing criticism as personal attacks, all this proves to us that we were correct.

I'm sorry you had this experience, I do share the feeling of toxicity all over the place.

I'm not sure if these accusations are about me, I certainly feel like I didn't do any of them but let me know if I need to defend.

I also am displeased with all the personal attacks here trying to for once solve the stat storm after all those years,
I did not expect that I'd trigger so many people trying to solve this issue that even ended up being a paper.

> we do not endorse this pr, we do not endorse the patchelf pr, and we do not endorse the process that got our work into this state. we do not want this merged.

If I understand correctly:

- you don't like your work was completed with claude help
- you don't like that it was completed for/without you

There's nothing I can do to fix these, but I would appreciate instead of personal attacks a review of the approach that is based on your work!
