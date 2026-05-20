From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-feature-combinations: init at 0.0.52
Date: Wed, 20 May 2026 11:48:55 +0000
Message-ID: <518134.rc3273647518@nixpkgs.nixlore.dev>
In-Reply-To: <518134.patch.7c92443205f0@nixpkgs.nixlore.dev>
References: <518134@nixpkgs.nixlore.dev> <518134.patch.7c92443205f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518134#discussion_r3273647518
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-feature-combinations/package.nix b/pkgs/by-name/ca/cargo-feature-combinations/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  meta = {
> +    description = "Cargo plugin to run commands against all combinations of features";
> +    homepage = "https://github.com/romnn/cargo-feature-combinations";
> +    license = lib.licenses.mit;
> +    maintainers = [
> +      lib.maintainers.pinage404
> +    ];

```suggestion
    maintainers = with lib.maintainers; [
        matthiasbeyer
        pinage404
    ];
```

Please add me as maintainer, I am interested in maintaining this.
