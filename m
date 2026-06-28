From: "kpbaks" <kpbaks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diffyml: init at 1.7.0
Date: Sun, 28 Jun 2026 11:02:40 +0000
Message-ID: <535583.rc3487762098@nixpkgs.nixlore.dev>
In-Reply-To: <535583.patch.511a336703ee@nixpkgs.nixlore.dev>
References: <535583@nixpkgs.nixlore.dev> <535583.patch.511a336703ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535583#discussion_r3487762098
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/diffyml/package.nix b/pkgs/by-name/di/diffyml/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  # and external tooling; unsuitable for the sandboxed build.
> +  preCheck = ''
> +    rm -rf test
> +  '';
> +
> +  meta = {
> +    description = "Structural YAML diff tool with Kubernetes awareness and CI-friendly output";
> +    homepage = "https://github.com/szhekpisov/diffyml";

```suggestion
    homepage = "https://szhekpisov.github.io/diffyml/";
    downloadPage = "https://github.com/szhekpisov/diffyml";
```
