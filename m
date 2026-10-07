From: "r0chd" <r0chd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sessiond-hooks: 0.1.0 -> 0.2.0
Date: Wed, 07 Oct 2026 20:04:21 +0000
Message-ID: <570687.rc4211414391@nixpkgs.nixlore.dev>
In-Reply-To: <570687.rc4211353759@nixpkgs.nixlore.dev>
References: <570687@nixpkgs.nixlore.dev> <570687.rc4211353759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570687#discussion_r4211414391
X-GitHub-Login: r0chd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/sessiond-hooks/package.nix b/pkgs/by-name/se/sessiond-hooks/package.nix
> @@ -1,26 +1,33 @@
> [...]
> -  src = fetchgit {
> -    url = "https://tangled.org/did:plc:ujej26vte653yzllxk3q2dtf";
> -    tag = "v${finalAttrs.version}";
> -    hash = "sha256-zVEHxDNjF0xRydp2Y+oqM6O5KqM4zZTv0IqlHGXCgsA=";
> +  src = fetchFromTangled {
> +    did = "did:plc:vj3bxta3i3cp26nn46yideoh";
> +    tag = "${finalAttrs.pname}-v${finalAttrs.version}";
> +    hash = "sha256-X2ePs10hjZNOcHAJuN4J5KeBQaW24E2jMRq0biNdY3E=";

yes, my bad for not mentioning it, moved core sessiond clients to one monorepo, it's much easier to maintain it
