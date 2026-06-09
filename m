From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack-cli-official: init at 4.2.0
Date: Tue, 09 Jun 2026 22:52:31 +0000
Message-ID: <529438.rc3384341174@nixpkgs.nixlore.dev>
In-Reply-To: <529438.patch.06e2d18dd9ff@nixpkgs.nixlore.dev>
References: <529438@nixpkgs.nixlore.dev> <529438.patch.06e2d18dd9ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529438#discussion_r3384341174
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slack-cli-official/package.nix b/pkgs/by-name/sl/slack-cli-official/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  vendorHash = "sha256-Xdb2TrvStvxzbY18obNV3GESoVtwp3Q1+7mhJ1WMvXY=";
> +
> +  subPackages = [ "." ];
> +
> +  ldflags = [
> +    "-s"
> +    "-w"

```suggestion
```
https://tip.golang.org/doc/go1.22#linker s implies w
