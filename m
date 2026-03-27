From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixie: init at 05.03.26
Date: Fri, 27 Mar 2026 00:45:12 +0000
Message-ID: <498042.rc2998420649@nixpkgs.nixlore.dev>
In-Reply-To: <498042.patch.9046279558b0@nixpkgs.nixlore.dev>
References: <498042@nixpkgs.nixlore.dev> <498042.patch.9046279558b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498042#discussion_r2998420649
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixie/package.nix b/pkgs/by-name/ni/nixie/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [
> +    zig_0_15
> +  ];
> +
> +  meta = {
> +    description = "A self-hostable, privacy friendly, and cool looking counter button for the countercultures";

```suggestion
    description = "Self-hostable, privacy friendly, and cool looking counter button for the countercultures";
```
