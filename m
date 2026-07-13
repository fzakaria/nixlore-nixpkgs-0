From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disktest: init at 2.1.0
Date: Mon, 13 Jul 2026 20:33:06 +0000
Message-ID: <476870.rc3573949655@nixpkgs.nixlore.dev>
In-Reply-To: <476870.patch.11f9d1079a2a@nixpkgs.nixlore.dev>
References: <476870@nixpkgs.nixlore.dev> <476870.patch.11f9d1079a2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476870#discussion_r3573949655
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/disktest/package.nix b/pkgs/by-name/di/disktest/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "mbuesch";
> +    repo = "disktest";
> +    tag = "disktest-${finalAttrs.version}";
> +    hash = "sha256-PjY0m56OjXGHEVMIvEJhlhPebCcehQNcyrYhjgRqmQ8=";
> +  };
> +
> +  cargoHash = "sha256-TSzvmvAE3iurb4LGvoiibYim+qOOvOo8UJZjRHtFsnU=";

```suggestion
  __structuredAttrs = true;

  cargoHash = "sha256-TSzvmvAE3iurb4LGvoiibYim+qOOvOo8UJZjRHtFsnU=";
```
- https://github.com/NixOS/nixpkgs/actions/runs/27511280238/job/81311722191#step:6:192
- https://github.com/NixOS/nixpkgs-vet/wiki/NPV-166#npv-166-__structuredattrs-must-evaluate-to-true-for-new-packages
