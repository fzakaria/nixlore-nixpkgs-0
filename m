From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lychee: 0.22.0 -> 0.23.0
Date: Mon, 16 Feb 2026 13:24:30 +0000
Message-ID: <490484.c3908492245@nixpkgs.nixlore.dev>
In-Reply-To: <490484@nixpkgs.nixlore.dev>
References: <490484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490484#issuecomment-3908492245
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 490484`
Commit: `45cc621ce99962458bc11146221fb6eb1485cf75`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- tests.testers.lycheeLinkCheck.fail
- tests.testers.lycheeLinkCheck.fail-emptyDirectory
- tests.testers.lycheeLinkCheck.ok

  :white_check_mark: 2 packages built:

- lychee
- tests.testers.lycheeLinkCheck.network

---

Error logs: `x86_64-linux`

tests.testers.lycheeLinkCheck.fail
<pre>https://cache.nixos.org/szrmkq09vfq61zs8d9dzs1l0ylaf1wzg.narinfo
https://edgelesssys.cachix.org/szrmkq09vfq61zs8d9dzs1l0ylaf1wzg.narinfo</pre>

tests.testers.lycheeLinkCheck.fail-emptyDirectory
<pre>https://cache.nixos.org/nfzbpc2qq1xs3p87f9qqgk6wd5qllxv3.narinfo
https://edgelesssys.cachix.org/nfzbpc2qq1xs3p87f9qqgk6wd5qllxv3.narinfo</pre>

tests.testers.lycheeLinkCheck.ok
<pre>https://cache.nixos.org/b98l33wd5jxm6kcm8714sz2gq0nvx5nc.narinfo
https://cache.nixos.org/0w7scb4dksmwwdrkd03d0pf46ysizl05.narinfo
https://cache.nixos.org/nar/1xxddx6pk7famhpczr6p8r2ld373idjsbj3q4dj6aam3m6z4xlx4.nar.xz
https://cache.nixos.org/nar/0ajf6v5n5ql6cyvnsdv7j792m6dz5pcjg2bdkj9h8pdpx22gn2rn.nar.xz
https://cache.nixos.org/hb47s1dw2irxp1sa3aq6cyip357g33ik.narinfo
https://edgelesssys.cachix.org/hb47s1dw2irxp1sa3aq6cyip357g33ik.narinfo
Checking internal links on /nix/store/0w7scb4dksmwwdrkd03d0pf46ysizl05-site/dist
    [WARN] Error loading CA root certificate: failed to read PEM from file: No such file or directory (os error 2) at &#x27;/no-cert-file.crt&#x27;
Error: Error creating request client: builder error

Caused by:
    0: builder error
    1: unexpected error: No CA certificates were loaded from the system</pre>
