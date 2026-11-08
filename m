From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/isponsorblocktv: init module
Date: Sun, 08 Nov 2026 17:03:44 +0000
Message-ID: <543034.rc4507030959@nixpkgs.nixlore.dev>
In-Reply-To: <543034.rc4506944502@nixpkgs.nixlore.dev>
References: <543034@nixpkgs.nixlore.dev> <543034.rc4506944502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543034#discussion_r4507030959
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/isponsorblocktv.nix b/nixos/modules/services/networking/isponsorblocktv.nix
> @@ -0,0 +1,141 @@
> [...]
> +        WorkingDirectory = "/var/lib/isponsorblocktv";
> +
> +        User = "isponsorblocktv";
> +        Group = "isponsorblocktv";
> +
> +        StateDirectory = "isponsorblocktv"; # /var/lib/isponsorblocktv
> +        StateDirectoryMode = "0700";
> +        RuntimeDirectory = "isponsorblocktv"; # /run/isponsorblocktv

no, we don't !
