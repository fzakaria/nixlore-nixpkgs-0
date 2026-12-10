From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zzt-rust: init at 1.0.1
Date: Thu, 10 Dec 2026 00:46:49 +0000
Message-ID: <600096.rc4865902233@nixpkgs.nixlore.dev>
In-Reply-To: <600096.patch.6b99a8bd8fef@nixpkgs.nixlore.dev>
References: <600096@nixpkgs.nixlore.dev> <600096.patch.6b99a8bd8fef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600096#discussion_r4865902233
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210004649.IqL61Hjnc1SxA1UUF2_9ejukOeKsQN7yGbq1JSfQ81U@z>

> diff --git a/pkgs/by-name/zz/zzt-rust/package.nix b/pkgs/by-name/zz/zzt-rust/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  alsa-lib,
> +  udev,
> +  libxkbcommon,
> +  wayland,
> +  libx11,
> +  libxcursor,
> +  libxi,
> +  libxrandr,

```suggestion
  libxrandr,
  nix-update-script
```
