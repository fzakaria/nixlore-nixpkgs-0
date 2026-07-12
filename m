From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] claude-code: 2.1.206 -> 2.1.207
Date: Sun, 12 Jul 2026 17:54:20 +0000
Message-ID: <540987.rc3566811949@nixpkgs.nixlore.dev>
In-Reply-To: <540987.patch.dff61847ca0b@nixpkgs.nixlore.dev>
References: <540987@nixpkgs.nixlore.dev> <540987.patch.dff61847ca0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540987#discussion_r3566811949
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code/manifest.json b/pkgs/by-name/cl/claude-code/manifest.json
> @@ -1,47 +1,68 @@
> [...]
>        "binary": "claude.exe",
> -      "checksum": "c17ac3a5a8edf5cfa658e82bd41fcf83170af21538e51cc9d4cbaeefe382aba3",
> -      "size": 243149984
> +      "checksum": "fa0c887a3f944ba1915766b525538b82b029ca8078ed6ee180c3b83c1b862521",
> +      "size": 243952800
>      }
> +  },
> +  "sdkCompat": {

New field in the manifest, I chose to keep for now 🤷
