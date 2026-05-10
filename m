From: "sotormd" <sotormd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusd: init at 3.3.0
Date: Sun, 10 May 2026 05:37:59 +0000
Message-ID: <516083.rc3214374681@nixpkgs.nixlore.dev>
In-Reply-To: <516083.patch.2a20600f69a6@nixpkgs.nixlore.dev>
References: <516083@nixpkgs.nixlore.dev> <516083.patch.2a20600f69a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516083#discussion_r3214374681
X-GitHub-Login: sotormd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusd/package.nix b/pkgs/by-name/ne/nexusd/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    sha256 = "sha256-c9y1NplODCIz+IZlZAyzm3G75D1wawTwbB6SZXZqjXc=";
> +  };
> +
> +  vendorHash = "sha256-1sZDoDcX/9upTZ8bL7l+ldsouBZVT+61RFSRaeB6Dm8=";
> +
> +  subPackages = [ "nexusd" ];
> +
> +  meta = {

Remember to add `meta.platforms` c:
if no platform is specified, the package [does not have prebuilt binaries](<https://nixos.org/manual/nixpkgs/stable/#var-meta-platforms>)
