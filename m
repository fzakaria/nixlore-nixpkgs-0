From: "MoonBurst" <MoonBurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kripton-gtk-theme: init at 0-unstable-2026-02-16
Date: Wed, 12 Aug 2026 02:20:08 +0000
Message-ID: <493067.c5261332605@nixpkgs.nixlore.dev>
In-Reply-To: <493067@nixpkgs.nixlore.dev>
References: <493067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493067#issuecomment-5261332605
X-GitHub-Login: MoonBurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @MoonBurst yeah you're almost there. Here's all you have left to do
> 
> In `pkgs/by-name/kr/kripton-gtk-theme/package.nix` change `maintainers = [ ];` to `maintainers = [ lib.maintainers.moonburst ];`
> 
> Then run these commands to squash the changes into the existing commit
> 
> ```
> git add pkgs/by-name/kr/kripton-gtk-theme/package.nix
> git commit --amend --no-edit
> git push --force
> ```
> 
> Then, in `maintainers/maintainer-list.nix`, add an entry like this
> 
> ```
> moonburst = {
>   name = "MoonBurst";
>   github = "MoonBurst";
>   githubId = 27172308;
> };
> ```
> 
>     * You can add an `email`, but it's not required
> 
>     * The file is ordered alphabetically, so make sure you put your entry in the right place
> 
> 
> Then create and push a commit for those changes
> 
> ```
> git add maintainers/maintainer-list.nix
> git commit -m "maintainers: add moonburst"
> git push
> ```

I've gone and done that. Thanks. Admittedly, most of what I've done is just try and copy stuff I've seen before. But getting things solidly set is actually really cool. I do want to avoid having too many out-of source flakes after all!
