From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mitmdump: init module
Date: Wed, 07 Oct 2026 12:21:56 +0000
Message-ID: <430912.rc4206798215@nixpkgs.nixlore.dev>
In-Reply-To: <430912.patch.d1a85fa112f9@nixpkgs.nixlore.dev>
References: <430912@nixpkgs.nixlore.dev> <430912.patch.d1a85fa112f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430912#discussion_r4206798215
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mitmdump/manual.md b/nixos/modules/services/networking/mitmdump/manual.md
> @@ -0,0 +1,200 @@
> [...]
> +      "content_view_lines_cutoff=2000"
> +    ];
> +  };
> +}
> +```
> +
> +This creates an `mitmdump-test1.service` systemd service.
> +We can then use `journalctl -u mitmdump-test1.service` to see the output.

```suggestion
Use `journalctl -u mitmdump-test1.service` to see the output.
```

Address the user directly. No `we` just say what the user should do.
