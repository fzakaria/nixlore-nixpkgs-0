From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: arrow 19 compilation fix with protobuf 30; snappy: restore of RTTI patch
Date: Sun, 27 Jul 2025 21:15:23 +0000
Message-ID: <427905.c3124731766@nixpkgs.nixlore.dev>
In-Reply-To: <427905@nixpkgs.nixlore.dev>
References: <427905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427905#issuecomment-3124731766
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@benaryorg: One problem: When porting the PR onto 7fd36ee82c0275fb545775cc5e4d30542899511d (`origin/nixos-unstable`) I get:

```
error: hash mismatch in fixed-output derivation '/nix/store/106kxr13p7105pbhwpxqdp4jmvm8k6rk-reenable-rtti.patch?rev=e3449869b466869fc6b8a03a1a528fa6.drv':
         specified: sha256-RMuM5yd6zP1eekN/+vfS54EyY4cFbGDVor1E1vj3134=
            got:    sha256-JhVhkHh7XPx1Bzf5xnOgWLgwh1oihX3O+emQWzE4Dho=
```
