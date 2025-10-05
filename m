From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-backend: init at 0.1.3
Date: Sun, 05 Oct 2025 05:50:03 +0000
Message-ID: <447753.rc2404299050@nixpkgs.nixlore.dev>
In-Reply-To: <447753.patch.2b2f2574bf36@nixpkgs.nixlore.dev>
References: <447753@nixpkgs.nixlore.dev> <447753.patch.2b2f2574bf36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447753#discussion_r2404299050
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terraform-backend/package.nix b/pkgs/by-name/te/terraform-backend/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    cp "$GOPATH/bin/cmd" $out/bin/terraform-backend
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "A state backend server which implements the Terraform HTTP backend API with pluggable modules for authentication, storage, locking and state encryption";

```suggestion
    description = "State backend server which implements the Terraform HTTP backend API with pluggable modules for authentication, storage, locking and state encryption";
```
