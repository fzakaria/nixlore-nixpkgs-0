From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] reaction: 2.2.1 -> 2.3.0; reaction-plugins: init
Date: Sun, 15 Feb 2026 17:42:21 +0000
Message-ID: <490062.rc2809750162@nixpkgs.nixlore.dev>
In-Reply-To: <490062.patch.43580e433137@nixpkgs.nixlore.dev>
References: <490062@nixpkgs.nixlore.dev> <490062.patch.43580e433137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490062#discussion_r2809750162
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/reaction.nix b/nixos/modules/services/security/reaction.nix

```suggestion
    };

    plugins = {
      ipset.enable = mkEnableOption "enable the [ipset](https://reaction.ppom.me/plugins/ipset.html) plugin";
      virtual.enable = mkEnableOption "enable the [virtual](https://reaction.ppom.me/plugins/virtual.html) plugin";
    };
```
