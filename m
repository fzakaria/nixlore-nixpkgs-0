From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tattoy: init at 0.1.8
Date: Thu, 31 Jul 2025 15:03:49 +0000
Message-ID: <428828.rc2245659298@nixpkgs.nixlore.dev>
In-Reply-To: <428828.rc2233973133@nixpkgs.nixlore.dev>
References: <428828@nixpkgs.nixlore.dev> <428828.rc2233973133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428828#discussion_r2245659298
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tattoy/package.nix b/pkgs/by-name/ta/tattoy/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    dbus
> +    libxcb
> +  ];
> +
> +  # tests do not pass

I went ahead and skipped the e2e tests for now
