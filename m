From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: KVMD
Date: Sun, 27 Jul 2025 15:56:23 +0000
Message-ID: <428203.c3124507990@nixpkgs.nixlore.dev>
In-Reply-To: <428203@nixpkgs.nixlore.dev>
References: <428203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428203#issuecomment-3124507990
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@crabdancing I got it working then sorta ran out of steam on it. It's definitely a lot of work, but I'm open to collaborating. I tried to get a bit of funding from a few sources, but nobody ever took to it, because their existing KVM solutions were good enough for them and they didn't care about the longer term impacts of having a device like this attached to the internet without a good update and maintenance story.

If I ever make a Flake for something, it's because I think it's unsuitable in some way for Nixpkgs, perhaps because of the maintenance costs of state of upstream software. Things like that can change over time though, especially by conversing with or talking to upstream maintainers about issues. But the author was not receptive to issues that Nix reveals, and to be fair they have a for-profit mission and need to get paid, so only care about Arch Linux and care less about making software that is not distro specific, since that is how they are distributing it for their "customers".

I posted a bit about my efforts in their Discord channel and was told to stop posting about it, so left. It's not as much of a community project as you might think, but the author is quite skilled and makes great software, which is published as-is for free.

They labelled Nix as a weird thing that they don't want to "support", even though the issues were applicable to a wide range of distributions, such as their use of hardcoded FHS and other paths which are Arch Linux specific for example, which prevents packaging in more contexts than just Nix, and them not wanting to use environment variables for some things was an example of where the upstream is not going to change and will always require manual and tedious patching in Nix without a general solution.
