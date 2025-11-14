From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bbox: init at 0.6.2; t-rex: drop
Date: Fri, 14 Nov 2025 08:34:17 +0000
Message-ID: <445739.rc2526464863@nixpkgs.nixlore.dev>
In-Reply-To: <445739.patch.e9d3d97743b9@nixpkgs.nixlore.dev>
References: <445739@nixpkgs.nixlore.dev> <445739.patch.e9d3d97743b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445739#discussion_r2526464863
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -102,6 +102,8 @@
>  
>  - `victoriametrics` no longer contains VictoriaLogs components. These have been separated into the new package `victorialogs`.
>  
> +- `t-rex` has been removed due to being broken in nixpkgs and the maintainer upstream replacing it with the [BBOX project](https://www.bbox.earth/). To migrate to BBOX refer the [migration guide](https://www.bbox.earth/docs/tile-server/guides/#migration-from-t-rex).

```suggestion
- `t-rex` has been removed due to being broken in nixpkgs and the upstream maintainer replacing it with the [BBOX project](https://www.bbox.earth/). To migrate to BBOX refer the [migration guide](https://www.bbox.earth/docs/tile-server/guides/#migration-from-t-rex).
```
