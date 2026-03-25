From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdlog: init at 1.10.0
Date: Wed, 25 Mar 2026 06:10:21 +0000
Message-ID: <502829.rc2986031225@nixpkgs.nixlore.dev>
In-Reply-To: <502829.patch.b33dd9860403@nixpkgs.nixlore.dev>
References: <502829@nixpkgs.nixlore.dev> <502829.patch.b33dd9860403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502829#discussion_r2986031225
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nerdlog/package.nix b/pkgs/by-name/ne/nerdlog/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  vendorHash = "sha256-hvv0dsE1yz85VLaBOE7RWbux8L8kVTihcA1HyyHRYAM=";
> +
> +  buildInputs = [ libx11 ];
> +
> +  subPackages = [ "cmd/nerdlog" ];
> +
> +  ldflags = [
> +    "-X github.com/dimonomid/nerdlog/version.version=${version}"

```suggestion
    "-X github.com/dimonomid/nerdlog/version.version=${finalAttrs.version}"
```
