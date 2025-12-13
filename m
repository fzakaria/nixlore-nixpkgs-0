From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {workflows/lint,ci/github-script}: lint commit messages
Date: Sat, 13 Dec 2025 21:15:46 +0000
Message-ID: <470523.rc2616533992@nixpkgs.nixlore.dev>
In-Reply-To: <470523.patch.7cf59724104e@nixpkgs.nixlore.dev>
References: <470523@nixpkgs.nixlore.dev> <470523.patch.7cf59724104e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470523#discussion_r2616533992
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/lint.yml b/.github/workflows/lint.yml
> @@ -124,3 +124,25 @@ jobs:
>              echo "If you're having trouble, ping @NixOS/nixpkgs-vet"
>              exit "$exitCode"
>            fi
> +
> +  commits:
> +    runs-on: ubuntu-24.04-arm

I think this should run ok on the new "slim" runners. (?)

```suggestion
    runs-on: ubuntu-slim
```

See https://github.com/NixOS/nixpkgs/pull/464633 and https://github.blog/changelog/2025-10-28-1-vcpu-linux-runner-now-available-in-github-actions-in-public-preview/
