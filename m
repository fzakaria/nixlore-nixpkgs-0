From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/check-target-branch-policy: add exemption for kernels
Date: Thu, 03 Sep 2026 02:35:48 +0000
Message-ID: <559316.rc3920519774@nixpkgs.nixlore.dev>
In-Reply-To: <559316.patch.5a4d138f793e@nixpkgs.nixlore.dev>
References: <559316@nixpkgs.nixlore.dev> <559316.patch.5a4d138f793e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559316#discussion_r3920519774
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/check-target-branch-policy.ts b/ci/github-script/check-target-branch-policy.ts

Shouldn't we require that kernel updates go to a `staging*` branch (generally `staging-nixos{,-2x.xx}`)?

```suggestion
  if (shouldCheckNixosRebuild && rebuildsAllTests) {
```
