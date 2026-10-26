From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tork: init at 0.5.0
Date: Mon, 26 Oct 2026 23:42:25 +0000
Message-ID: <540992.rc4383688317@nixpkgs.nixlore.dev>
In-Reply-To: <540992.patch.b4aa41f868d8@nixpkgs.nixlore.dev>
References: <540992@nixpkgs.nixlore.dev> <540992.patch.b4aa41f868d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540992#discussion_r4383688317
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tork/package.nix b/pkgs/by-name/to/tork/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  vendorHash = "sha256-gQLqY3trLGP/2teQlR+px+/iIKyzEs90pi52ufRXufc=";
> +
> +  subPackages = [ "cmd/tork" ];
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.version=${finalAttrs.version}"

```suggestion
    "-X=main.version=${finalAttrs.version}"
```
