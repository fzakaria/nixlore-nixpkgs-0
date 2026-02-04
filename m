From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] netbox_4_5: init at 4.5.5
Date: Wed, 04 Feb 2026 16:26:09 +0000
Message-ID: <485109.rc2764860690@nixpkgs.nixlore.dev>
In-Reply-To: <485109.patch.0b17b78d01a8@nixpkgs.nixlore.dev>
References: <485109@nixpkgs.nixlore.dev> <485109.patch.0b17b78d01a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485109#discussion_r2764860690
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netbox_4_5/package.nix b/pkgs/by-name/ne/netbox_4_5/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +
> +  passthru = {
> +    python = py;
> +    # PYTHONPATH of all dependencies used by the package
> +    pythonPath = py.pkgs.makePythonPath dependencies;
> +    inherit (py.pkgs) gunicorn;
> +    tests = {
> +      netbox = nixosTests.netbox_4_3;

```suggestion
      netbox = nixosTests.netbox_4_5;
```
