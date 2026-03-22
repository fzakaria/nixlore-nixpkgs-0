From: "andrew-isakov" <andrew-isakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openvpn3-25
Date: Sun, 22 Mar 2026 07:25:15 +0000
Message-ID: <502073.c4105721823@nixpkgs.nixlore.dev>
In-Reply-To: <502073@nixpkgs.nixlore.dev>
References: <502073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502073#issuecomment-4105721823
X-GitHub-Login: andrew-isakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The proposed fix looks like a crutch that can completely break off DCO in the future. I think it would be more correct to fix protobuf_33 in openvpn3/package.nix. in wait for openvpn3-26 :)
the build from the overlay with protobuf_33 was successful.
```
✓  /etc  nix  pkg  openvpn3 
⚛ 6.19.8  diff package.nix original_package.nix
14c14
<   protobuf_33,
---
>   protobuf,
93c93
<     protobuf_33
---
>     protobuf
-----
in lines 14, 93
```
@azban

upd: https://peps.python.org/pep-0020/ rule #3 :)
