From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slobdict: init at 1.0.0
Date: Tue, 23 Dec 2025 09:24:32 +0000
Message-ID: <473271.rc2642545781@nixpkgs.nixlore.dev>
In-Reply-To: <473271.patch.68f6f4675efd@nixpkgs.nixlore.dev>
References: <473271@nixpkgs.nixlore.dev> <473271.patch.68f6f4675efd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473271#discussion_r2642545781
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slobdict/package.nix b/pkgs/by-name/sl/slobdict/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +  preFixup = ''
> +    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
> +  '';
> +
> +  strictDeps = true;
> +
> +  meta = {
> +    homepage = "github.com/MuntashirAkon/SlobDict";

```suggestion
    homepage = "https://github.com/MuntashirAkon/SlobDict";
```
