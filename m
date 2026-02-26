From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.myenergi: init at 0.1.14
Date: Thu, 26 Feb 2026 23:40:27 +0000
Message-ID: <476576.rc2861824302@nixpkgs.nixlore.dev>
In-Reply-To: <476576.patch.dfe30cba8c7e@nixpkgs.nixlore.dev>
References: <476576@nixpkgs.nixlore.dev> <476576.patch.dfe30cba8c7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476576#discussion_r2861824302
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/myenergi/package.nix b/pkgs/servers/home-assistant/custom-components/myenergi/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    repo = "ha-myenergi";
> +    rev = "71d4ddff0a9328924107a35442f3b587a5adceed";
> +    hash = "sha256-yjgTUA+XZbShGo2+MHmsqnl5XvmA/5YJdU2lLH51k58=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    black
> +    flake8

```suggestion
```
those are linters
