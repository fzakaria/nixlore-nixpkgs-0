From: "Maxwell-lt" <Maxwell-lt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] itgmania: add new package scope for themes, update to 1.2.1
Date: Fri, 27 Mar 2026 20:06:17 +0000
Message-ID: <501591.rc3002966833@nixpkgs.nixlore.dev>
In-Reply-To: <501591.rc2997858848@nixpkgs.nixlore.dev>
References: <501591@nixpkgs.nixlore.dev> <501591.rc2997858848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501591#discussion_r3002966833
X-GitHub-Login: Maxwell-lt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/it/itgmania/themes/itg3encore.nix b/pkgs/by-name/it/itgmania/themes/itg3encore.nix
> @@ -0,0 +1,32 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
> +
> +  meta = {
> +    description = "An upgraded port of ITG3's Encore theme";
> +    homepage = "https://github.com/DarkBahamut162/itg3encore";
> +    # No license specified in the repository

If the author wants it to stay unlicensed, then I think we need to at least mark it as lib.licenses.unfree. For reference, CC BY-NC-SA 4.0 is considered to be unfree by nixpkgs: https://github.com/NixOS/nixpkgs/blob/master/lib/licenses.nix#L367
```nix
    cc-by-nc-sa-40 = {
      spdxId = "CC-BY-NC-SA-4.0";
      fullName = "Creative Commons Attribution Non Commercial Share Alike 4.0";
      free = false;
    };
```
