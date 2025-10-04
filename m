From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent-exporter: init at 1.12.1
Date: Sat, 04 Oct 2025 01:21:52 +0000
Message-ID: <440033.rc2403645039@nixpkgs.nixlore.dev>
In-Reply-To: <440033.r3301416803@nixpkgs.nixlore.dev>
References: <440033@nixpkgs.nixlore.dev> <440033.r3301416803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440033#discussion_r2403645039
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qb/qbittorrent-exporter/package.nix b/pkgs/by-name/qb/qbittorrent-exporter/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +}:
> +buildGo125Module rec {
> +  pname = "qbittorrent-exporter";
> +  version = "1.11.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "martabal";
> +    repo = pname;

```suggestion
    repo = "qbittorrent-exporter";
```
Not a big issue, but that's discouraged: https://github.com/NixOS/nixpkgs/issues/277994
