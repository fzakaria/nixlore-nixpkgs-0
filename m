From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-menu: 0.4.5 -> 0.5.3
Date: Sat, 21 Feb 2026 13:12:40 +0000
Message-ID: <489555.r3835544237@nixpkgs.nixlore.dev>
In-Reply-To: <489555@nixpkgs.nixlore.dev>
References: <489555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489555#pullrequestreview-3835544237
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`./result/bin/bwm --help` works, [release notes](https://github.com/firecat53/bitwarden-menu/releases) mention that since v0.5 bitwarden-menu needs Python 3.10, which seems to be the case:

```bash
$ cat ./result/bin/bwm 

# ...
PATH='/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin'$PATH
# ...
```

Reviewed-by: Patryk27 <Patryk27@users.noreply.github.com>
