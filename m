From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/firefox: make variant librewolf
Date: Mon, 08 Dec 2025 23:45:51 +0000
Message-ID: <467398.rc2600536577@nixpkgs.nixlore.dev>
In-Reply-To: <467398.r3554590387@nixpkgs.nixlore.dev>
References: <467398@nixpkgs.nixlore.dev> <467398.r3554590387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467398#discussion_r2600536577
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
> @@ -16,6 +16,8 @@
>  
>  - [udp-over-tcp](https://github.com/mullvad/udp-over-tcp), a tunnel for proxying UDP traffic over a TCP stream. Available as `services.udp-over-tcp`.
>  
> +- Add `programs.librewolf` module with the same functionality as `programs.firefox`

```suggestion
- [librewolf](https://librewolf.net/), a module with the same functionality as `programs.firefox`. Available as `programs.librewolf`.
```
