From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julec: 0.1.7 -> 0.2.0
Date: Fri, 27 Mar 2026 15:58:10 +0000
Message-ID: <486399.r4022124710@nixpkgs.nixlore.dev>
In-Reply-To: <486399@nixpkgs.nixlore.dev>
References: <486399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486399#pullrequestreview-4022124710
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tried to play around with it but I got
```
back-end compiler could not used: std/os: Cmd: "clang++": executable file not found in $PATH
```
It works when I add clang to my path. You may consider patching it to use the clang from nixpkgs instead of PATH to improve reproducibility and ease of use.

Regarding versioning I would prefer to be consistent with nixpkgs and just use `0-unstable-...` or inherit it from `julec`.

The above are preexisting issues though and can be fixed in a followup so let's not delay this update more.

Reviewed-by: marcin-serwin <marcin-serwin@users.noreply.github.com>
