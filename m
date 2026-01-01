From: "Merikei" <Merikei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pyspread: fix, adopt, modernize
Date: Thu, 01 Jan 2026 23:33:30 +0000
Message-ID: <466075.c3704231944@nixpkgs.nixlore.dev>
In-Reply-To: <466075@nixpkgs.nixlore.dev>
References: <466075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466075#issuecomment-3704231944
X-GitHub-Login: Merikei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So once everything is sorted I do this?
```shell
git reset HEAD~3
git checkout .
# 'maintainers: add Merikei' is the latest change

# add Merikei maintainer
git commit -am "pyspread: add Merikei maintainer"

# re-add changes & more to address your comments
git commit -am "pyspread: fix, refactor"

git cherrypick 1a61a7ce09ae4e4450ff095eb70918bb2446ffd7 # pyspread: 2.4 -> 2.4.3

git push --force --set-upstream origin HEAD
```
