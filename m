From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collectl: init at 4.3.20.1
Date: Fri, 15 Aug 2025 00:28:01 +0000
Message-ID: <433364.rc2277999480@nixpkgs.nixlore.dev>
In-Reply-To: <433364.patch.3f4a4648bd10@nixpkgs.nixlore.dev>
References: <433364@nixpkgs.nixlore.dev> <433364.patch.3f4a4648bd10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433364#discussion_r2277999480
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/collectl/package.nix b/pkgs/by-name/co/collectl/package.nix
> @@ -0,0 +1,162 @@
> [...]
> +    description = "Performance monitoring tool for Linux systems";
> +    longDescription = ''
> +      Collectl is a light-weight performance monitoring tool capable of reporting
> +      interactively as well as logging to disk. It reports statistics on cpu, disk,
> +      infiniband, lustre, memory, network, nfs, process, quadrics, slabs and more
> +      in easy to read format.
> +
> +      The --config option allows specifying a custom configuration file path,

```suggestion
      The `--config` option allows specifying a custom configuration file path,
```
You can use markdown in the `longDescription`.
