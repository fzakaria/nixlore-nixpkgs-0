From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ISSUE_TEMPLATE: add the package request stub
Date: Wed, 20 Aug 2025 17:52:28 +0000
Message-ID: <434609.rc2288895043@nixpkgs.nixlore.dev>
In-Reply-To: <434609.patch.f2bb8a4dfbce@nixpkgs.nixlore.dev>
References: <434609@nixpkgs.nixlore.dev> <434609.patch.f2bb8a4dfbce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434609#discussion_r2288895043
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/10_package_request.yml b/.github/ISSUE_TEMPLATE/10_package_request.yml
> @@ -0,0 +1,31 @@
> [...]
> +
> +        This change has the benefit of decreasing future maintainer burden on the long term, and was implemented after several contributors reached a consensus. You can read more about this on Pull Request [#391926](https://github.com/NixOS/nixpkgs/pull/391926) and Issue [#425040](https://github.com/NixOS/nixpkgs/issues/425040).
> +
> +        ---
> +  - type: "checkboxes"
> +    id: "ignored"
> +    attributes:
> +      label: "Again, we no longer use package requests to package new software. Please open a pull request instead."

This can be simplified:

```suggestion
      label: "Again, we no longer use package requests. Please open a pull request instead."
```
