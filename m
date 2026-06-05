From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/avahi-daemon: disable the full mDNS NSS module by default
Date: Fri, 05 Jun 2026 14:03:15 +0000
Message-ID: <526821.rc3363159248@nixpkgs.nixlore.dev>
In-Reply-To: <526821.patch.e8e86c94e71b@nixpkgs.nixlore.dev>
References: <526821@nixpkgs.nixlore.dev> <526821.patch.e8e86c94e71b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526821#discussion_r3363159248
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/avahi-daemon.nix b/nixos/modules/services/networking/avahi-daemon.nix
> @@ -262,6 +262,28 @@ in
> [...]
> +        lookups for any IP address.
> +
> +        [1]: https://github.com/avahi/nss-mdns/tree/master#etcmdnsallow
> +
> +        ::: {.note}
> +        Enabling this option will introduce a 5 second delay to failed reverse
> +        hostname lookups. For example, this will often add a 5 second delay to
> +        ping. See [#291108](https://github.com/NixOS/nixpkgs/issues/291108).

```suggestion
        ping.
```
lets avoid that we necro bump this issue
