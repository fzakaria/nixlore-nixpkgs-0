From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] workflows/codeowners: move into PR workflow
Date: Wed, 20 Aug 2025 14:56:53 +0000
Message-ID: <434555.rc2288457477@nixpkgs.nixlore.dev>
In-Reply-To: <434555.patch.15be04f7a2e2@nixpkgs.nixlore.dev>
References: <434555@nixpkgs.nixlore.dev> <434555.patch.15be04f7a2e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434555#discussion_r2288457477
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check.yml b/.github/workflows/check.yml
> @@ -70,3 +81,72 @@ jobs:
> [...]
> +  # handling untrusted PR input.
> +  owners:
> +    runs-on: ubuntu-24.04-arm
> +    timeout-minutes: 5
> +    steps:
> +      - uses: actions/checkout@08c6903cd8c0fde910a37f88322edcfb5dd907a8 # v5.0.0
> +        with:
> +          sparse-checkout: .github/actions

```suggestion
          sparse-checkout: .github/actions

```

(Consistent whitespace between steps)

---

EDIT: this matches the prior whitespace in the old `codeowners-v2.yml` workflow, so it isn't any worse than before.
