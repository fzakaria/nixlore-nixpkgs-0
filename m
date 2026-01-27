From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: add enableHardening option
Date: Tue, 27 Jan 2026 16:06:49 +0000
Message-ID: <484382.rc2732755182@nixpkgs.nixlore.dev>
In-Reply-To: <484382.patch.4006a9b21c61@nixpkgs.nixlore.dev>
References: <484382@nixpkgs.nixlore.dev> <484382.patch.4006a9b21c61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484382#discussion_r2732755182
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
> @@ -588,6 +589,22 @@ in
> [...]
> +          These include limiting access to the filesystem, devices and network
> +          capabilities.
> +
> +          ::: {.note}
> +          Disabling this will increase the potential attack surface if the
> +          wpa_supplicant daemon becomes compromised, but it may be necessary
> +          for more complex enterprise networks (for example requiring
> +          access to mutable files, smart cards o TPM devices).

```suggestion
          access to mutable files, smart cards or TPM devices).
```
