From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helm-values-schema-json: init at 2.3.1
Date: Thu, 04 Dec 2025 20:22:31 +0000
Message-ID: <467659.rc2590457666@nixpkgs.nixlore.dev>
In-Reply-To: <467659.patch.bbb65f0656df@nixpkgs.nixlore.dev>
References: <467659@nixpkgs.nixlore.dev> <467659.patch.bbb65f0656df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467659#discussion_r2590457666
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-values-schema-json.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-values-schema-json.nix
> @@ -0,0 +1,45 @@
> [...]
> +buildGoModule rec {
> +  pname = "helm-values-schema-json";
> +  version = "2.3.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "losisin";
> +    repo = "helm-values-schema-json";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
