From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] loops-server: init at 1.0.0-beta.14; nixos/loops-server: init
Date: Tue, 01 Sep 2026 20:41:47 +0000
Message-ID: <548899.rc3908253763@nixpkgs.nixlore.dev>
In-Reply-To: <548899.patch.186c4d8d847a@nixpkgs.nixlore.dev>
References: <548899@nixpkgs.nixlore.dev> <548899.patch.186c4d8d847a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548899#discussion_r3908253763
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/loops-server.nix b/nixos/tests/loops-server.nix
> @@ -0,0 +1,111 @@
> [...]
> +  testScript = ''
> +    import json
> +    import shlex
> +
> +    ADMIN_EMAIL = "admin@example.org"
> +    ADMIN_PASSWORD = "admin123"
> +
> +    server.start

```suggestion
    server.start()
```

missed this! ;)
