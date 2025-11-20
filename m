From: "HHR2020" <HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: 2.4.2 -> 2.4.3
Date: Thu, 20 Nov 2025 04:51:18 +0000
Message-ID: <461294.rc2544323453@nixpkgs.nixlore.dev>
In-Reply-To: <461294.rc2544267437@nixpkgs.nixlore.dev>
References: <461294@nixpkgs.nixlore.dev> <461294.rc2544267437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461294#discussion_r2544323453
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-verge-rev/service.nix b/pkgs/by-name/cl/clash-verge-rev/service.nix
> @@ -1,47 +1,42 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace src/lib.rs \
> +      --replace-fail "/tmp/verge/clash-verge-service.sock" "/run/clash-verge-rev/service.sock"
> +  '';
>  
>    nativeBuildInputs = [
> -    pkg-config
> +    procps # needed for tests

Good point
