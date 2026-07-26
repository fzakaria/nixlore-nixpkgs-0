From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] u3-tool: modernize
Date: Sun, 26 Jul 2026 21:46:33 +0000
Message-ID: <546073.rc3653505150@nixpkgs.nixlore.dev>
In-Reply-To: <546073.patch.75417cf0ff12@nixpkgs.nixlore.dev>
References: <546073@nixpkgs.nixlore.dev> <546073.patch.75417cf0ff12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546073#discussion_r3653505150
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/u3/u3-tool/package.nix b/pkgs/by-name/u3/u3-tool/package.nix
> @@ -10,13 +10,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
>    enableParallelBuilding = true;
>  
>    src = fetchFromGitHub {
>      # original sourceforge mirror does not provide direct access to tag 1.0
>      owner = "marcusrugger";
>      repo = "u3-tool";
> -    rev = "${finalAttrs.pname}-${finalAttrs.version}";

not sure why this was changed but tag is called u3-tool-1.0:

```

trying https://github.com/marcusrugger/u3-tool/archive/refs/tags/u3-tools-1.0.tar.gz
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed
  0      0   0      0   0      0      0      0                              0
  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 404
```
