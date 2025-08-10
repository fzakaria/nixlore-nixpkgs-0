From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnet: fix problems with --runtime flags
Date: Sun, 10 Aug 2025 20:57:09 +0000
Message-ID: <432571.rc2265437758@nixpkgs.nixlore.dev>
In-Reply-To: <432571.patch.83117ab9302e@nixpkgs.nixlore.dev>
References: <432571@nixpkgs.nixlore.dev> <432571.patch.83117ab9302e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432571#discussion_r2265437758
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ArchiSteamFarm/default.nix b/pkgs/applications/misc/ArchiSteamFarm/default.nix
> @@ -26,7 +26,15 @@ buildDotnetModule rec {
>  
>    nugetDeps = ./deps.json;
>  
> -  projectFile = "ArchiSteamFarm.sln";
> +  projectFile = [

```suggestion
  projectFiles = [
```
lists usually have a s suffix
