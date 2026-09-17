From: "DADA30000" <DADA30000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_7_2.nvidia_x11
Date: Thu, 17 Sep 2026 15:16:19 +0000
Message-ID: <554125.c5716782565@nixpkgs.nixlore.dev>
In-Reply-To: <554125@nixpkgs.nixlore.dev>
References: <554125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554125#issuecomment-5716782565
X-GitHub-Login: DADA30000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > this issue exists for a month now, why no one makes the backport?
> > >
> > >
> > > I'm still new to NixOS and Nix so not me for sure, while I think you could check if there's a issue for updating Nvidia driver as a whole because it's why this issue exists when I used the manually select driver fix method. I later checked Nvidia's site to see if it was the same as the stable release, it was
> >
> >
> > nope, this is the main issue for this, and there are no other PRs/issues, this was more of a question to maintainers [@Kiskae](https://github.com/Kiskae) [@edwtjo](https://github.com/edwtjo) one of them replied with the fix (that should be backported), and have not made a PR for a month now... for some reason?
>
> From curiosity do you know where I can easily find what's the latest default Nvidia driver? Or something like that. It would make it easier to find the Sha256 and all that used to configure which Nvidia driver to use

you can check unstable
https://github.com/user-attachments/assets/bd697b81-c0f1-4cb4-b00c-0b4a805c5b4b
or just on nvidia website, like download the linux .run and it should have driver version in name/link, and you can hash it
