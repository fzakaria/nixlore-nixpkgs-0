From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] togl, libtogl: init at 0.5.0
Date: Thu, 11 Jun 2026 17:17:01 +0000
Message-ID: <526149.rc3397809642@nixpkgs.nixlore.dev>
In-Reply-To: <526149.patch.4c974e875df8@nixpkgs.nixlore.dev>
References: <526149@nixpkgs.nixlore.dev> <526149.patch.4c974e875df8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526149#discussion_r3397809642
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/togl/package.nix b/pkgs/by-name/to/togl/package.nix

Overall: 
- it seems like this is your own project
- said project has 0 stars, so it looks like you don't have a lot of users yet
- Your project seems half vibecoded (and given your user count may not be tested enough):

```ShellSession
$ git rev-list --all --count
93

$ git log | grep -c 'claude\.ai'
20
```

I'm sorry, but usually we don't accept packages like that. See the [package guidelines](https://github.com/nixos/nixpkgs/blob/master/pkgs/README.md)

> Is the package ready for general use? We don't want to include projects that are too immature or are going to be abandoned immediately

> How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small. A good estimate is checking upstream issues and pull requests, or other software repositories.

Thanks for having a go at nixpkgs contribution though. From a purely "how does the PR code look" standpoint you did great :+1:

I do however think this won't be merged as of right now. I'd recommend that you stick to your flake for now.
