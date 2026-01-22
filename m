From: "natsukagami" <natsukagami@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owncloud-client: 6.0.2 -> 6.0.3
Date: Thu, 22 Jan 2026 15:39:13 +0000
Message-ID: <479281.c3785079402@nixpkgs.nixlore.dev>
In-Reply-To: <479281@nixpkgs.nixlore.dev>
References: <479281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479281#issuecomment-3785079402
X-GitHub-Login: natsukagami
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This didn't build for me (hash mismatch on source). Upstream overwrote the tag?

```
error: hash mismatch in fixed-output derivation '/nix/store/z68fciybr6xfalsywqsqk3bik3pl37z4-source.drv':
         specified: sha256-11ZqCqFKJexMRH73IEBRuNx5Dxf4aMHlShwull0z4hI=
            got:    sha256-RNa3i+Qf/cPE+TvYFt5FjbQcHgep3z/XBzno/EyJ3EQ=
```
