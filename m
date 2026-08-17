From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grub2: 2.12 -> 2.14
Date: Mon, 17 Aug 2026 23:55:22 +0000
Message-ID: <481112.c5321649394@nixpkgs.nixlore.dev>
In-Reply-To: <481112@nixpkgs.nixlore.dev>
References: <481112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481112#issuecomment-5321649394
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > why when I update a PR does something unrelated to my PR have to be fucked up?
> 
> Yeah, super frustrating to have to keep updating PRs, and also experience unrelated failures.
> 
> It's important that we update GRUB2, and this PR removing so many patches is good to see too. We should try to merge this earlier in the development cycle.
> 
> I've not had time to look more into siraben's comments, but they look reasonable. I will try to find time to investigate more, and give any more context, as I did with some other comments.
> 
> I'm happy to merge this PR after they have been addressed.

I've addressed siraben's comments. The second comment is not doable without breaking the ability to patch the source code. I cannot reproduce the third one.
