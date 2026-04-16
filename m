From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squix: init at 0.4.0-beta
Date: Thu, 16 Apr 2026 21:12:48 +0000
Message-ID: <510711.rc3096404729@nixpkgs.nixlore.dev>
In-Reply-To: <510711.patch.49f5f323e942@nixpkgs.nixlore.dev>
References: <510711@nixpkgs.nixlore.dev> <510711.patch.49f5f323e942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510711#discussion_r3096404729
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/squix/package.nix b/pkgs/by-name/sq/squix/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.Version=${finalAttrs.version}"
> +  ];
> +
> +  meta = {
> +    description = "SQL command-line client with query management and interactive results.";

In nixpkgs, `meta.description` is typically written without a trailing period (see e.g. `pkgs/by-name/sq/sqlc/package.nix:45`). Consider dropping the final `.` to match repository style and avoid inconsistent formatting in package listings.
```suggestion
    description = "SQL command-line client with query management and interactive results";
```
