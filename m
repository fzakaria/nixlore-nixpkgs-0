From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pigeons: init 0.2.1
Date: Mon, 17 Aug 2026 23:08:03 +0000
Message-ID: <553734.rc3799445322@nixpkgs.nixlore.dev>
In-Reply-To: <553734.patch.c4eece51935d@nixpkgs.nixlore.dev>
References: <553734@nixpkgs.nixlore.dev> <553734.patch.c4eece51935d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553734#discussion_r3799445322
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pigeons/package.nix b/pkgs/by-name/pi/pigeons/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  cargoHash = "sha256-0fYPpP/pFtlG3Ws+nI1PWOcv1jbVQ1bERL439dCFDgA=";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Connect to any machine behind a NAT or firewall with plain SSH";
> +    homepage = "https://pigeons.computer";
> +    license = with lib.licenses; [

```suggestion
    license = with lib.licenses; OR [
```
We're trying to get more specific with licensing :)
