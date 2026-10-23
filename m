From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nordvpn: 5.4.1 -> 6.0.1
Date: Fri, 23 Oct 2026 06:48:36 +0000
Message-ID: <577673.rc4356895926@nixpkgs.nixlore.dev>
In-Reply-To: <577673.patch.8716ce3ee9fb@nixpkgs.nixlore.dev>
References: <577673@nixpkgs.nixlore.dev> <577673.patch.8716ce3ee9fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577673#discussion_r4356895926
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/cli.nix b/pkgs/by-name/no/nordvpn/cli.nix
> @@ -19,34 +18,7 @@
> [...]
> -        "05-tunnelblick-openvpn_xorpatch-d.diff"
> -        "06-tunnelblick-openvpn_xorpatch-e.diff"
> -      ]);
> -  });
> -
> -in
> -buildGoModule (finalAttrs: {
> +buildGo127Module (finalAttrs: {

```suggestion
buildGoModule (finalAttrs: {
```
