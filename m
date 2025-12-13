From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {workflows/lint,ci/github-script}: lint commit messages
Date: Sat, 13 Dec 2025 21:37:20 +0000
Message-ID: <470523.rc2616543526@nixpkgs.nixlore.dev>
In-Reply-To: <470523.rc2616533992@nixpkgs.nixlore.dev>
References: <470523@nixpkgs.nixlore.dev> <470523.rc2616533992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470523#discussion_r2616543526
X-GitHub-Login: mdaniels5757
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

Done; also decreased timeout to 5min. I reran all the tests with it, they all look good to me.
