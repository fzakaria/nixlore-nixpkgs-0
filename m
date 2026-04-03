From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sesh: 2.20.0 -> 2.24.2
Date: Fri, 03 Apr 2026 20:43:48 +0000
Message-ID: <505829.rc3034321828@nixpkgs.nixlore.dev>
In-Reply-To: <505829.patch.55523eb0f4ea@nixpkgs.nixlore.dev>
References: <505829@nixpkgs.nixlore.dev> <505829.patch.55523eb0f4ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505829#discussion_r3034321828
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/sesh/package.nix b/pkgs/by-name/se/sesh/package.nix
> @@ -4,25 +4,34 @@
> [...]
>      go-mockery
> +    writableTmpDirAsHomeHook
>    ];
> +
>    src = fetchFromGitHub {
>      owner = "joshmedeski";
>      repo = "sesh";
>      rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
nit
