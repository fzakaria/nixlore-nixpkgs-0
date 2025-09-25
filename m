From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roon-server: 2.53.1544 -> 2.54.1554
Date: Thu, 25 Sep 2025 10:11:29 +0000
Message-ID: <434783.c3333245215@nixpkgs.nixlore.dev>
In-Reply-To: <434783@nixpkgs.nixlore.dev>
References: <434783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434783#issuecomment-3333245215
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sehe Yes it is automated, however the bot can be delayed by many days, even weeks. It is rather slow.

A manual PR is always welcome to speed the process up. 

You can use the update script to easily create the patch:

```
cd your-nixpkgs/
./pkgs/by-name/ro/roon-server/update.py
git diff pkgs/by-name/ro/roon-server/package.nix
# git add, git commit etc
```

I'll let you try that out if if you want and refrain for creating the PR for the new 2.55.1559
