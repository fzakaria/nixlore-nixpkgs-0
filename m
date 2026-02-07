From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] helm-schema-gen: init at 0.20.2
Date: Sat, 07 Feb 2026 12:43:59 +0000
Message-ID: <487946.rc2777501623@nixpkgs.nixlore.dev>
In-Reply-To: <487946.patch.fc5a23429c44@nixpkgs.nixlore.dev>
References: <487946@nixpkgs.nixlore.dev> <487946.patch.fc5a23429c44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487946#discussion_r2777501623
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helm-schema-gen/package.nix b/pkgs/by-name/he/helm-schema-gen/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    tag = "${finalAttrs.version}";
> +    hash = "sha256-jQ0jTv8e6JLoN/HAK55aQfLGRUVTOklJviAr1EgptQk=";
> +  };
> +
> +  vendorHash = "sha256-JV9/za2NeRmWTLrP9Urr5Ak/Am85uFTq+hFgTurtPUU=";
> +
> +  subPackages = ["cmd/helm-schema"];
> +

This file deviates from the prevailing nixpkgs formatting conventions (e.g., no spaces inside list literals like `["cmd/helm-schema"]`, and similar spacing issues). Please run the repo formatter (nixpkgs-fmt/nixfmt) or adjust to the common style (`[ "..." ]`, `[ versionCheckHook ]`, `nix-update-script { };`) to keep diffs consistent and avoid style CI failures.
