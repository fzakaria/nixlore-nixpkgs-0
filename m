From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fetchFromGitea -> fetchFromCodeberg
Date: Sat, 03 Oct 2026 17:05:26 +0000
Message-ID: <569892.c5971409922@nixpkgs.nixlore.dev>
In-Reply-To: <569892@nixpkgs.nixlore.dev>
References: <569892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569892#issuecomment-5971409922
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please use `treewide: fetchFromGitea -> fetchFromCodeberg` commit message.

```sh
git log --all --grep='^various:' --format='%H' | wc -l
     394
git log --all --grep='^treewide:' --format='%H' | wc -l
    2988
```
