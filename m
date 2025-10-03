From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brave-sync: Add package brave-sync to nixpkgs.
Date: Fri, 03 Oct 2025 00:22:41 +0000
Message-ID: <448018.rc2400442945@nixpkgs.nixlore.dev>
In-Reply-To: <448018.patch.bb616949db9d@nixpkgs.nixlore.dev>
References: <448018@nixpkgs.nixlore.dev> <448018.patch.bb616949db9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448018#discussion_r2400442945
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brave-sync/package.nix b/pkgs/by-name/br/brave-sync/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  '';
> +
> +  # Network tests hang (only in the nixbld environment) and there
> +  # are a few timeouts. Disabling for now.
> +  doCheck = false;
> +
> +  meta = {
> +    description = "Sync server implemented in go to communicate with Brave sync clients.";

```suggestion
    description = "Sync server implemented in go to communicate with Brave sync clients";
```
