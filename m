From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i2pd: add tunnel type options
Date: Wed, 26 Nov 2025 18:49:53 +0000
Message-ID: <440542.r3512323805@nixpkgs.nixlore.dev>
In-Reply-To: <440542@nixpkgs.nixlore.dev>
References: <440542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440542#pullrequestreview-3512323805
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@Nuxssss you should rebase instead of merging, i.e. sync your fork and do this:
```
git reset --hard b2dd0ca0c865
git rebase -S master
git push --force
```
