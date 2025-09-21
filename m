From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plasma-applet-resources-monitor: init at 3.1.1
Date: Sun, 21 Sep 2025 06:03:37 +0000
Message-ID: <443059.rc2365964483@nixpkgs.nixlore.dev>
In-Reply-To: <443059.patch.b48ae6214252@nixpkgs.nixlore.dev>
References: <443059@nixpkgs.nixlore.dev> <443059.patch.b48ae6214252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443059#discussion_r2365964483
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plasma-applet-resources-monitor/package.nix b/pkgs/by-name/pl/plasma-applet-resources-monitor/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "Resources monitor - Plasma 6 widget";
> +    longDescription = ''
> +      Plasmoid for monitoring CPU, memory, network traffic, GPUs and disks IO.
> +    '';
> +    license = lib.licenses.gpl3Only;

The author fixed their license mismatch, it's `gpl3Plus` now: https://github.com/orblazer/plasma-applet-resources-monitor/commit/e60aa0168c39d8470631714924ccce653f8a75c2. Welp, it's already outside of 3.1.1, so keep it as a reminder for when a new version comes out
```suggestion
    license = lib.licenses.gpl3Only; # TODO: gpl3Plus established in e60aa0168c39d8470631714924ccce653f8a75c2
```
