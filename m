From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] contact: init at 1.3.16
Date: Thu, 31 Jul 2025 02:15:03 +0000
Message-ID: <427048.rc2244200054@nixpkgs.nixlore.dev>
In-Reply-To: <427048.patch.a271356a4a7b@nixpkgs.nixlore.dev>
References: <427048@nixpkgs.nixlore.dev> <427048.patch.a271356a4a7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427048#discussion_r2244200054
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/contact/package.nix b/pkgs/by-name/co/contact/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  version = "1.3.16";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "pdxlocations";
> +    repo = "contact";
> +    tag = version;
> +    hash = "sha256-Fezjvs+aP2Qlp0A6P4/5QogVOHkxRaey9ZkI70va19Y=";

## `nixpkgs-review` result for [#427048](https://github.com/NixOS/nixpkgs/pull/427048)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 427048`

Logs: https://github.com/Iamanaws/nixpkgs-review-gha/actions/runs/16638094105

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- contact
- contact.dist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- contact
- contact.dist

---
```suggestion
    hash = "sha256-buT3c8mcDgzUF9FP/nkvSijaqnyQgD87vQGU73qn3K4=";
```
