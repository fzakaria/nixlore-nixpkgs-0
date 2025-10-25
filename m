From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pods: 2.1.2 -> 2.2.0, fix CVE-2025-62518, add versionCheckHook
Date: Sat, 25 Oct 2025 13:10:16 +0000
Message-ID: <455333.rc2462783351@nixpkgs.nixlore.dev>
In-Reply-To: <455333.rc2462103310@nixpkgs.nixlore.dev>
References: <455333@nixpkgs.nixlore.dev> <455333.rc2462103310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455333#discussion_r2462783351
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pods/package.nix b/pkgs/by-name/po/pods/package.nix
> @@ -16,22 +18,29 @@
> [...]
> +    src = fetchFromGitHub {
> +      owner = "marhkb";
> +      repo = "pods";
> +      tag = "v${version}";
> +      hash = "sha256-m+0XjxY0nDAJbVX3r/Jfg+G+RU8Q51e0ZXxkdH69SiQ=";
> +    };
> +
> +    patches = [ ./cve-2025-62516.patch ];

Yes 🗿
