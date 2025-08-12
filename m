From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-init: init at 0.1.0
Date: Tue, 12 Aug 2025 21:46:32 +0000
Message-ID: <433154.rc2271367952@nixpkgs.nixlore.dev>
In-Reply-To: <433154.patch.d0c03e4c5abf@nixpkgs.nixlore.dev>
References: <433154@nixpkgs.nixlore.dev> <433154.patch.d0c03e4c5abf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433154#discussion_r2271367952
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-init/src/activate.rs b/pkgs/by-name/ni/nixos-init/src/activate.rs
> @@ -0,0 +1,101 @@
> [...]
> +    Ok(())
> +}
> +
> +/// Setup /usr/bin/env.
> +///
> +/// We have to setup /usr for `NixOS` to work.
> +///
> +/// We do this hwere accidentally. /usr/bin/env is currently load-bearing for `NixOS`.

```suggestion
/// We do this here accidentally. /usr/bin/env is currently load-bearing for `NixOS`.
```
