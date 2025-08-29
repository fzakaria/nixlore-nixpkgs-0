From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bant: 0.2.1 -> 0.2.2
Date: Fri, 29 Aug 2025 03:10:54 +0000
Message-ID: <438057.c3235570883@nixpkgs.nixlore.dev>
In-Reply-To: <438057@nixpkgs.nixlore.dev>
References: <438057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438057#issuecomment-3235570883
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[logs](https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/17312291798/job/49148575313#step:6:3603) say

```
       > ERROR: Could not build Bazel
       For full logs, run:
         nix log /nix/store/d5y3f2b8801y4kpm9vk4pdnjnskj5yib-bazel-7.6.0.drv
```

bazel doesn't seem to build on aarch64-darwin

edit: maybe https://github.com/NixOS/nixpkgs/pull/435110?
