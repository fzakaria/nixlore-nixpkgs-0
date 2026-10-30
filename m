From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] modular-services: add user creation/spec support
Date: Fri, 30 Oct 2026 15:00:42 +0000
Message-ID: <579760.rc4425038461@nixpkgs.nixlore.dev>
In-Reply-To: <579760@nixpkgs.nixlore.dev>
References: <579760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579760#discussion_r4425038461
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/README-modular-services.md b/nixos/README-modular-services.md
> @@ -33,6 +33,7 @@ When reviewing a modular service, you should check the following. Details and ra
>  - [ ] Has a `meta.maintainers` attribute
>  - [ ] Systemd-specific definitions are behind `optionalAttrs (options ? systemd)` to promote portability.
>  - [ ] `_class = "service"`
> +- [ ] User/group needs are expressed through the portable `identity.*` requests (`lib/services/identity.nix`) instead of binding users or groups directly, so that the service stays portable and the service manager resolves them.

this sounds pretty pre-#540863, which is fair here, but after should no longer be specific to this user topic (you don't "do" things, just offer info)
