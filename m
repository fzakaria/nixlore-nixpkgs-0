From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stunner-webrtc: init at 0.5.8
Date: Wed, 23 Jul 2025 10:31:23 +0000
Message-ID: <427706.rc2225105404@nixpkgs.nixlore.dev>
In-Reply-To: <427706.patch.f5650227261c@nixpkgs.nixlore.dev>
References: <427706@nixpkgs.nixlore.dev> <427706.patch.f5650227261c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427706#discussion_r2225105404
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stunner-webrtc/package.nix b/pkgs/by-name/st/stunner-webrtc/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-A/k43ZOk/JIpCHBI1ygFBjmbDWWmLMIzuDbM6+8FKdw=";
> +  };
> +
> +  vendorHash = "sha256-cXvHNn4BbVVUVgy5IwCe/K1ISV8CyDilJrNYEK2QFU8=";
> +
> +  meta = {
> +    description = "Test and exploit STUN, TURN and TURN over TCP servers.";

```suggestion
    description = "Test and exploit STUN, TURN and TURN over TCP servers";
```
