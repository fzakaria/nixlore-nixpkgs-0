From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] workflows: use cachix consistently
Date: Wed, 20 Aug 2025 15:14:00 +0000
Message-ID: <435294.rc2288503175@nixpkgs.nixlore.dev>
In-Reply-To: <435294.patch.6ee40e79314d@nixpkgs.nixlore.dev>
References: <435294@nixpkgs.nixlore.dev> <435294.patch.6ee40e79314d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435294#discussion_r2288503175
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/lint.yml b/.github/workflows/lint.yml
> @@ -9,6 +9,9 @@ on:
>        targetSha:
>          required: true
>          type: string
> +    secrets:

> Not adding this to `treefmt`, because this looks at *all* the files in the repo, so needs to re-run even when iterating on CI only.

Should we be explicit about this with a comment in the `treefmt` job/step?
