From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eventstore: 23.6.0 -> 24.10.6
Date: Mon, 25 Aug 2025 07:20:58 +0000
Message-ID: <436377.rc2297320539@nixpkgs.nixlore.dev>
In-Reply-To: <436377.patch.ff25426dfb73@nixpkgs.nixlore.dev>
References: <436377@nixpkgs.nixlore.dev> <436377.patch.ff25426dfb73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436377#discussion_r2297320539
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ev/eventstore/package.nix b/pkgs/by-name/ev/eventstore/package.nix
> @@ -8,28 +8,29 @@
> [...]
> +  version = "24.10.6";
>  
>    src = fetchFromGitHub {
>      owner = "EventStore";
>      repo = "EventStore";
> -    rev = "oss-v${version}";
> -    hash = "sha256-+Wxm6yusaCoqXIbsi0ZoALAviKUyNMQwbzsQtBK/PCo=";
> +    rev = "v${version}";

Nit
```suggestion
    tag = "v${version}";
```
