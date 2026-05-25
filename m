From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] flightgear: flightgear: 2024.1.5 -> 2024.1.6-rc1; modernization
Date: Mon, 25 May 2026 20:45:16 +0000
Message-ID: <522052.c4537126928@nixpkgs.nixlore.dev>
In-Reply-To: <522052@nixpkgs.nixlore.dev>
References: <522052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522052#issuecomment-4537126928
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't have a 91c? Locally my commits in this change are:
> 
>     * [1a8c1ba](https://github.com/NixOS/nixpkgs/commit/1a8c1baabb8fc0fca1ae522c5cc00ede618d70a5)
> 
>     * [baa60e0](https://github.com/NixOS/nixpkgs/commit/baa60e0bbb19398f7985a6c85c2b98769904d5c3)
> 
>     * [143c629](https://github.com/NixOS/nixpkgs/commit/143c629ac1c717fabf9f2d34eca59f21cd30f14f)
> 
>     * [0f458ac](https://github.com/NixOS/nixpkgs/commit/0f458acccabe8292a683a2d75be433c9104941c2)
> 
>     * [54084c9](https://github.com/NixOS/nixpkgs/commit/54084c92e435c0537276fa9357fbe972b6d91976)
> 
>     * [b4db4e4](https://github.com/NixOS/nixpkgs/commit/b4db4e40758004e3a0decec63cf351edfb9b4b76)
> 
>     * [a6ebab0](https://github.com/NixOS/nixpkgs/commit/a6ebab063245ade7c589e726744a18cf47342eeb)
> 
> 
> When I run all commits eval
> 
> ```
> (°◡◦)⊃━━ [1a8c1ba,
> baa60e0,
> 143c629,
> 0f458ac,
> 54084c9,
> b4db4e4,
> a6ebab0] | each { git checkout $in; nix-instantiate -A flightgear}
> ```

yeah, i forgot to fetch :-)
