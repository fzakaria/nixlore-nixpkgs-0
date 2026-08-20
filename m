From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-feature-combinations: 0.4.3 -> 0.5.0
Date: Thu, 20 Aug 2026 13:13:19 +0000
Message-ID: <554160.r4983075955@nixpkgs.nixlore.dev>
In-Reply-To: <554160@nixpkgs.nixlore.dev>
References: <554160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554160#pullrequestreview-4983075955
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I did

```sh
gh pr checkout 554160
nix-build -A cargo-feature-combinations

cd project_using_cargo_with_severals_features
/nix/store/wrp3vz8hwb7zkyv9n7qarag9wrc6lyff-cargo-feature-combinations-0.5.0/bin/cargo-feature-combinations clippy
```

It works, so LGTM

@NixOS/nixpkgs-merge-bot merge

Reviewed-by: pinage404 <pinage404@users.noreply.github.com>
