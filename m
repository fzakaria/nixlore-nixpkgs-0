From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-minimal-versions: init at 0.1.37
Date: Thu, 01 Oct 2026 19:20:24 +0000
Message-ID: <561567.rc4159516081@nixpkgs.nixlore.dev>
In-Reply-To: <561567.patch.56aac8328494@nixpkgs.nixlore.dev>
References: <561567@nixpkgs.nixlore.dev> <561567.patch.56aac8328494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561567#discussion_r4159516081
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-minimal-versions/package.nix b/pkgs/by-name/ca/cargo-minimal-versions/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  propagatedBuildInputs = [
> +    cargo-hack
> +  ];
> +
> +  __structuredAttrs = true;
> +
> +  meta = {
> +    description = "Cargo subcommand for proper use of -Z minimal-versions and -Z direct-minimal-versions.";

```suggestion
    description = "Cargo subcommand for proper use of -Z minimal-versions and -Z direct-minimal-versions";
```
