From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xla: init at unstable-2025-01-21
Date: Fri, 23 Jan 2026 19:11:26 +0000
Message-ID: <483141.rc2722493345@nixpkgs.nixlore.dev>
In-Reply-To: <483141.patch.20c34f99dfbd@nixpkgs.nixlore.dev>
References: <483141@nixpkgs.nixlore.dev> <483141.patch.20c34f99dfbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483141#discussion_r2722493345
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xl/xla/package.nix b/pkgs/by-name/xl/xla/package.nix
> @@ -0,0 +1,183 @@
> [...]
> +  protobuf,
> +  snappy,
> +  sqlite,
> +  zlib,
> +}:
> +
> +let
> +  version = "unstable-2025-01-21";

Unstable versions should be prefixed with the current major, here it would be `0` (becauses it none)
```suggestion
  version = "0-unstable-2025-01-21";
```
