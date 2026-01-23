From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rqbit: init service module
Date: Fri, 23 Jan 2026 13:43:41 +0000
Message-ID: <483071.rc2721248935@nixpkgs.nixlore.dev>
In-Reply-To: <483071.patch.084807da0fbd@nixpkgs.nixlore.dev>
References: <483071@nixpkgs.nixlore.dev> <483071.patch.084807da0fbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483071#discussion_r2721248935
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/rqbit.nix b/nixos/modules/services/torrent/rqbit.nix
> @@ -0,0 +1,140 @@
> [...]
> +      description = "Group account under which rqbit runs.";
> +    };
> +
> +    download-dir = mkOption {
> +      type = types.nullOr types.path;
> +      default = null;
> +      example = "/mnt/storage/torrents";
> +      description = "Directory where to download torrents. Defaults to ${defaultDownloadDir}.";

```suggestion
      type = types.path;
      default = "defaultDownloadDir"";
      example = "/mnt/storage/torrents";
      description = "Directory where to download torrents.";
```
