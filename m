From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tsidp: pass dir flag to avoid state being created in $HOME/.config
Date: Wed, 15 Oct 2025 13:05:08 +0000
Message-ID: <452238.rc2432490235@nixpkgs.nixlore.dev>
In-Reply-To: <452238.patch.fd20b1b44bfe@nixpkgs.nixlore.dev>
References: <452238@nixpkgs.nixlore.dev> <452238.patch.fd20b1b44bfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452238#discussion_r2432490235
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/tsidp.nix b/nixos/modules/services/security/tsidp.nix
> @@ -180,7 +183,7 @@ in
>  
>            DynamicUser = true;
>            StateDirectory = "tsidp";

```suggestion
          StateDirectory = baseNameOf stateDir;
```
