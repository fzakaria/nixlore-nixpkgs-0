From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] servo: 0-unstable-2025-07-30 -> 0.0.1-unstable-2025-10-20
Date: Wed, 22 Oct 2025 12:17:09 +0000
Message-ID: <453957.rc2451890028@nixpkgs.nixlore.dev>
In-Reply-To: <453957.patch.bd66b2590a62@nixpkgs.nixlore.dev>
References: <453957@nixpkgs.nixlore.dev> <453957.patch.bd66b2590a62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453957#discussion_r2451890028
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/servo/package.nix b/pkgs/by-name/se/servo/package.nix
> @@ -159,7 +173,6 @@ rustPlatform.buildRustPackage {
>    };
>  
>    meta = {

Also, could you please add the NGI team as well (since Servo is an [NGI project](https://nlnet.nl/project/Servo/))?

```nix
    teams = with lib.teams; [ ngi ];
```
