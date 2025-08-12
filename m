From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-init: init at 0.1.0
Date: Tue, 12 Aug 2025 21:49:09 +0000
Message-ID: <433154.rc2271372447@nixpkgs.nixlore.dev>
In-Reply-To: <433154.patch.d0c03e4c5abf@nixpkgs.nixlore.dev>
References: <433154@nixpkgs.nixlore.dev> <433154.patch.d0c03e4c5abf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433154#discussion_r2271372447
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-init/src/lib.rs b/pkgs/by-name/ni/nixos-init/src/lib.rs
> @@ -0,0 +1,129 @@
> [...]
> +            "Failed to verify init {} is inside a NixOS toplevel",
> +            path.as_ref().display()
> +        )
> +    }
> +    Ok(toplevel)
> +}
> +
> +/// Find the canocalized path of the init in the sysroot.

```suggestion
/// Find the canonicalized path of the init in the sysroot.
```
