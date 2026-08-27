From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncalayer: init at 1.4
Date: Thu, 27 Aug 2026 13:01:32 +0000
Message-ID: <540015.rc3871933744@nixpkgs.nixlore.dev>
In-Reply-To: <540015.patch.1f227008d9d2@nixpkgs.nixlore.dev>
References: <540015@nixpkgs.nixlore.dev> <540015.patch.1f227008d9d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540015#discussion_r3871933744
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nc/ncalayer/package.nix b/pkgs/by-name/nc/ncalayer/package.nix
> @@ -0,0 +1,258 @@
> [...]
> +        echo "Unknown option: $1" >&2
> +        show_help
> +        exit 1
> +        ;;
> +    esac
> +  '';
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
