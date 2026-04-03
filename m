From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fooyin: 0.9.2 -> 0.11.1
Date: Fri, 03 Apr 2026 12:14:29 +0000
Message-ID: <504583.rc3032634974@nixpkgs.nixlore.dev>
In-Reply-To: <504583.patch.17c6f78468cf@nixpkgs.nixlore.dev>
References: <504583@nixpkgs.nixlore.dev> <504583.patch.17c6f78468cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504583#discussion_r3032634974
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fooyin/package.nix b/pkgs/by-name/fo/fooyin/package.nix
> @@ -12,24 +11,27 @@
> [...]
> +  version = "0.10.2";
>  
>    src = fetchFromGitHub {
>      owner = "ludouzi";
>      repo = "fooyin";
>      tag = "v" + finalAttrs.version;
> -    hash = "sha256-sQ1zsQ/6OHGPkofiKhusCrpW2XnO+PpMvH1M2OG5Huw=";
> +    hash = "sha256-pCTqrTs3Qb3QivDSx24gY19R4NDpC2/Bc5trviKnsoA=";

```suggestion
    hash = "sha256-mrERtHhmfEfK79pSEYFILW9WebtKVhbuXdQ52WTGa5A=";
```
