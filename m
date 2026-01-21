From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorflow-lite: 2.13.0 -> 2.20.0, switch build to cmake
Date: Wed, 21 Jan 2026 13:54:46 +0000
Message-ID: <463497.rc2712683071@nixpkgs.nixlore.dev>
In-Reply-To: <463497.patch.7147c87d89de@nixpkgs.nixlore.dev>
References: <463497@nixpkgs.nixlore.dev> <463497.patch.7147c87d89de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463497#discussion_r2712683071
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/farmhash/package.nix b/pkgs/by-name/fa/farmhash/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +      hash = "sha256-xDD+mhvkJNIsIbhym+xhOtSrIzqtbgKpehgfPxFbEv0=";
> +    })
> +  ];
> +
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    description = "FarmHash, a family of hash functions.";

The description ends with a period, which is inconsistent with Nixpkgs style guidelines. Package descriptions should not end with periods.
```suggestion
    description = "FarmHash, a family of hash functions";
```
