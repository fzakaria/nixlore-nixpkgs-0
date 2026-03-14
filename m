From: "applejag" <applejag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helm-values-schema-json: init at 2.3.1
Date: Sat, 14 Mar 2026 14:13:21 +0000
Message-ID: <467659.rc2935335310@nixpkgs.nixlore.dev>
In-Reply-To: <467659.patch.bbb65f0656df@nixpkgs.nixlore.dev>
References: <467659@nixpkgs.nixlore.dev> <467659.patch.bbb65f0656df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467659#discussion_r2935335310
X-GitHub-Login: applejag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/plugins/default.nix b/pkgs/applications/networking/cluster/helm/plugins/default.nix
> @@ -18,4 +18,6 @@
>    helm-schema = callPackage ./helm-schema.nix { };
>  
>    helm-unittest = callPackage ./helm-unittest.nix { };
> +
> +  helm-values-schema-json = callPackage ./helm-values-schema-json.nix { };

losisin/helm-values-schema-json already exists. The existing `helm-schema` plugin is that one.
