From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent-exporter: init at 1.12.1
Date: Sat, 04 Oct 2025 01:26:12 +0000
Message-ID: <440033.rc2403646653@nixpkgs.nixlore.dev>
In-Reply-To: <440033.r3301416803@nixpkgs.nixlore.dev>
References: <440033@nixpkgs.nixlore.dev> <440033.r3301416803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440033#discussion_r2403646653
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qb/qbittorrent-exporter/package.nix b/pkgs/by-name/qb/qbittorrent-exporter/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +buildGo125Module rec {
> +  pname = "qbittorrent-exporter";
> +  version = "1.11.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "martabal";
> +    repo = pname;
> +    rev = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
Let's use tag if we're not referencing a commit
