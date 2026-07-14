From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome-device-builder: init at 1.6.1
Date: Tue, 14 Jul 2026 12:36:32 +0000
Message-ID: <535285.rc3578984877@nixpkgs.nixlore.dev>
In-Reply-To: <535285.rc3572984513@nixpkgs.nixlore.dev>
References: <535285@nixpkgs.nixlore.dev> <535285.rc3572984513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535285#discussion_r3578984877
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/esphome/default.nix b/pkgs/development/python-modules/esphome/default.nix
> @@ -0,0 +1,267 @@
> [...]
> +  nativeCheckInputs = [
> +    hypothesis
> +    mock
> +    pytest-asyncio
> +    pytest-cov-stub
> +    pytest-mock
> +    pytestCheckHook
> +    git

done
