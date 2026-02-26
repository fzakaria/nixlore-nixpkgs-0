From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Thu, 26 Feb 2026 14:01:30 +0000
Message-ID: <490985.rc2859214966@nixpkgs.nixlore.dev>
In-Reply-To: <490985.patch.716e8be9571e@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev> <490985.patch.716e8be9571e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985#discussion_r2859214966
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/traefik.nix b/nixos/tests/traefik.nix
> @@ -4,7 +4,10 @@
>  {
>    name = "traefik";
>    meta = with pkgs.lib.maintainers; {

```suggestion
  meta = with lib.maintainers; {
```
lib should be a function input for `runTest` (or `handleTest`, I forgot which one is the newer one)
