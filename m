From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] livegrep: init at 0-unstable-2026-01-06
Date: Wed, 15 Apr 2026 21:39:53 +0000
Message-ID: <510423.rc3089528590@nixpkgs.nixlore.dev>
In-Reply-To: <510423.patch.128e9f5c9e17@nixpkgs.nixlore.dev>
References: <510423@nixpkgs.nixlore.dev> <510423.patch.128e9f5c9e17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510423#discussion_r3089528590
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/livegrep/package.nix b/pkgs/by-name/li/livegrep/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +  passthru = {
> +    inherit rules_js;
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = with lib; {
> +    description = "Livegrep is a tool, partially inspired by Google Code Search, for interactive regex search of ~gigabyte-scale source repositories.";
> +    homepage = "http://livegrep.com/";

```suggestion
    homepage = "http://livegrep.com/";
    downloadPage = "https://github.com/livegrep/livegrep";
```
