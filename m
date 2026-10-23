From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivliostyle: prune deps before install
Date: Fri, 23 Oct 2026 06:01:17 +0000
Message-ID: <577655.r5624518942@nixpkgs.nixlore.dev>
In-Reply-To: <577655@nixpkgs.nixlore.dev>
References: <577655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577655#pullrequestreview-5624518942
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested locally, thank you.
```console
$ nix run .#dix -- ./result ./result-aft
<<< /nix/store/c02jxwiacd0jdf4s77411xq0kdpczsld-vivliostyle-11.2.0
>>> /nix/store/l61s6vvsxbxhw3mwjr05s619n5hzknan-vivliostyle-11.2.0

CHANGED
[C.] vivliostyle -218 MiB

PATHS: 354 -> 354 (+1, -1)
SIZE: 2.36 GiB -> 2.14 GiB
DIFF: -218 MiB
```
chromium seems to be failing on master.

Reviewed-by: phanirithvij <phanirithvij@users.noreply.github.com>
