From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] liboprf: 0.8.0 -> 0.9.2; python313Packages.ble-serial: init at 3.0.0
Date: Tue, 02 Sep 2025 17:34:40 +0000
Message-ID: <439603.rc2316744290@nixpkgs.nixlore.dev>
In-Reply-To: <439603.rc2316643988@nixpkgs.nixlore.dev>
References: <439603@nixpkgs.nixlore.dev> <439603.rc2316643988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439603#discussion_r2316744290
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ble-serial/default.nix b/pkgs/development/python-modules/ble-serial/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +      bless
> +    ];
> +  };
> +
> +  pythonImportsCheck = [
> +    "ble_serial"
> +  ];
> +

I don't think this can be tested by us as I think it requires real hardware (see [test.py](https://github.com/Jakeler/ble-serial/blob/3f1a619208a0eb372a0993aadc086c4842946f21/tests/test.py)).
