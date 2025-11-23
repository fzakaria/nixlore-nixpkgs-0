From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] framework-led-matrix-monitor: init at 2.1.3
Date: Sun, 23 Nov 2025 14:20:02 +0000
Message-ID: <464268.rc2554112331@nixpkgs.nixlore.dev>
In-Reply-To: <464268.patch.befb9737b560@nixpkgs.nixlore.dev>
References: <464268@nixpkgs.nixlore.dev> <464268.patch.befb9737b560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464268#discussion_r2554112331
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/framework-led-matrix-monitor/package.nix b/pkgs/by-name/fr/framework-led-matrix-monitor/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  pname = "framework-led-matrix-monitor";
> +  version = "1.1.1";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "timoteuszelle";
> +    repo = "led-matrix";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
