From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrsc-launcher: init at 5.29.0
Date: Sat, 15 Nov 2025 01:05:58 +0000
Message-ID: <460098.rc2529352662@nixpkgs.nixlore.dev>
In-Reply-To: <460098.patch.8476942144c7@nixpkgs.nixlore.dev>
References: <460098@nixpkgs.nixlore.dev> <460098.patch.8476942144c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460098#discussion_r2529352662
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openrsc-launcher/package.nix b/pkgs/by-name/op/openrsc-launcher/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +      --prefix PATH : ${jdk8}/bin \
> +      --add-flags "-jar $out/share/OpenRSC.jar --dir ~/.local/share/openrsc --no-update"
> +  '';
> +
> +  JAVA_TOOL_OPTIONS = "-Dfile.encoding=UTF8";
> +
> +  meta = {
> +    description = "OpenRSC is a free, open-source launcher for various Classic (2001-2004) RSC servers";

```suggestion
    description = "Free, open-source launcher for various Classic (2001-2004) RSC servers";
```
