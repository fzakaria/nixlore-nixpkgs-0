From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whph: init at 0.16.5
Date: Sat, 06 Sep 2025 16:30:07 +0000
Message-ID: <440683.rc2327868034@nixpkgs.nixlore.dev>
In-Reply-To: <440683.patch.d48f7bfa20f6@nixpkgs.nixlore.dev>
References: <440683@nixpkgs.nixlore.dev> <440683.patch.d48f7bfa20f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440683#discussion_r2327868034
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whph/package.nix b/pkgs/by-name/wh/whph/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  buildInputs =
> +    with gst_all_1;
> +    [
> +      gstreamer
> +      gst-plugins-base
> +      gst-plugins-good
> +    ]

```suggestion
    (with gst_all_1;
    [
      gstreamer
      gst-plugins-base
      gst-plugins-good
    ])
```
proper separation of scopes
