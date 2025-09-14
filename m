From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: pin the linked docs
Date: Sun, 14 Sep 2025 18:09:56 +0000
Message-ID: <442440.rc2347483716@nixpkgs.nixlore.dev>
In-Reply-To: <442440.patch.9d5859c1249f@nixpkgs.nixlore.dev>
References: <442440@nixpkgs.nixlore.dev> <442440.patch.9d5859c1249f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442440#discussion_r2347483716
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/pipewire.nix b/nixos/modules/services/desktops/pipewire/pipewire.nix
> @@ -144,7 +144,7 @@ in
>  
>            Enabling system-wide PipeWire is however not recommended and disabled
>            by default according to
> -          https://github.com/PipeWire/pipewire/blob/master/NEWS
> +          https://github.com/PipeWire/pipewire/blob/9df770eb168749926cd37558d05bbdf00d5e4b4d/NEWS#L6905-L6907

```suggestion
          https://github.com/PipeWire/pipewire/blob/0.3.11/NEWS#L14-L16
```
a bit more readable URL + the lines are now at the top of the changelog
