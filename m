From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages: migrate to by-name
Date: Fri, 10 Oct 2025 07:36:51 +0000
Message-ID: <449896.c3388664453@nixpkgs.nixlore.dev>
In-Reply-To: <449896@nixpkgs.nixlore.dev>
References: <449896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449896#issuecomment-3388664453
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `git add -f  pkgs/development/python-modules/by-name/re/result/package.nix`
> 
> Better fix the `.gitignore` file so that it doesn't do that anymore?

It does this for the old path:
```
!pkgs/development/python-modules/result
```

~Do you reckon i should also update the path in this PR?~
You are saying me to do that sorry. My slow ass didnt get that. Doing it rn.
