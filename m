From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omp: 18.13.3 -> 18.14.0
Date: Sat, 14 Nov 2026 14:51:36 +0000
Message-ID: <581098.rc4574078952@nixpkgs.nixlore.dev>
In-Reply-To: <581098.patch.f8cf9b67c5eb@nixpkgs.nixlore.dev>
References: <581098@nixpkgs.nixlore.dev> <581098.patch.f8cf9b67c5eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581098#discussion_r4574078952
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omp/package.nix b/pkgs/by-name/om/omp/package.nix

```suggestion
    maintainers = with lib.maintainers; [
      malix
      adamcstephens
    ];
```
