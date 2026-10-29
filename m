From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: fix dead links
Date: Thu, 29 Oct 2026 10:06:33 +0000
Message-ID: <580232.rc4411018382@nixpkgs.nixlore.dev>
In-Reply-To: <580232.patch.694d2ee10805@nixpkgs.nixlore.dev>
References: <580232@nixpkgs.nixlore.dev> <580232.patch.694d2ee10805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580232#discussion_r4411018382
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -184,8 +184,8 @@ in
>            Configuration for the [connection] section of NetworkManager.conf.
>            Refer to
>            [
> -            https://developer.gnome.org/NetworkManager/stable/NetworkManager.conf.html#id-1.2.3.11
> -          ](https://developer.gnome.org/NetworkManager/stable/NetworkManager.conf.html)
> +            https://networkmanager.dev/docs/api/latest/NetworkManager.conf.html#id-1.2.3.11
> +          ](https://networkmanager.dev/docs/api/latest/NetworkManager.conf.html#id-1.2.3.11)

Looks like this was produced by the Docbook → Markdown. Maybe just use the autolink format:
```
          <https://networkmanager.dev/docs/api/latest/NetworkManager.conf.html#id-1.2.3.11>
```
