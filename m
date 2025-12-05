From: "ScOut3R" <ScOut3R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helm-values-schema-json: init at 2.3.1
Date: Fri, 05 Dec 2025 01:20:10 +0000
Message-ID: <467659.rc2591095013@nixpkgs.nixlore.dev>
In-Reply-To: <467659.rc2590461210@nixpkgs.nixlore.dev>
References: <467659@nixpkgs.nixlore.dev> <467659.rc2590461210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467659#discussion_r2591095013
X-GitHub-Login: ScOut3R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-values-schema-json.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-values-schema-json.nix
> @@ -0,0 +1,45 @@
> [...]
> +    install -dm755 $out/${pname}
> +    mv $out/bin $out/${pname}/
> +    mv $out/${pname}/bin/{helm-values-schema-json,../schema}
> +    install -m644 -Dt $out/${pname} plugin.yaml
> +    install -m644 -Dt $out/${pname} plugin.complete
> +  '';
> +
> +  meta = with lib; {

Thanks for pointing this out, I think I fixed it. I used the `helm-dt` plugin for reference.
