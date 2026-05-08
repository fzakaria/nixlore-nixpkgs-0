From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amnezia-vpn: rework premium
Date: Fri, 08 May 2026 18:09:02 +0000
Message-ID: <518110.rc3210512435@nixpkgs.nixlore.dev>
In-Reply-To: <518110.patch.fc35ff6c8566@nixpkgs.nixlore.dev>
References: <518110@nixpkgs.nixlore.dev> <518110.patch.fc35ff6c8566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518110#discussion_r3210512435
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amnezia-vpn/prod_agw_public_key b/pkgs/by-name/am/amnezia-vpn/prod_agw_public_key
> @@ -0,0 +1,14 @@
> +-----BEGIN PUBLIC KEY-----

Shouldn't there be a qualifier on these?
```suggestion
-----BEGIN RSA PUBLIC KEY-----
```

```suggestion
-----BEGIN PGP PUBLIC KEY-----
```
