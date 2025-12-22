From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eventsourcingdb: init at 1.2.0
Date: Mon, 22 Dec 2025 12:43:26 +0000
Message-ID: <473262.rc2639768845@nixpkgs.nixlore.dev>
In-Reply-To: <473262.patch.f0a9b1032707@nixpkgs.nixlore.dev>
References: <473262@nixpkgs.nixlore.dev> <473262.patch.f0a9b1032707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473262#discussion_r2639768845
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ev/eventsourcingdb/package.nix b/pkgs/by-name/ev/eventsourcingdb/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  nativeBuildInputs = [ autoPatchelfHook ];
> +
> +  dontBuild = true;
> +  dontConfigure = true;
> +  dontUnpack = true;
> +
> +  sourceRoot = ".";

```
  sourceRoot = ".";
```

Why sourceRoot??
