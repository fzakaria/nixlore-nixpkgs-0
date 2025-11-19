From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mathpix-snipping-tool: 03.00.0072 -> 03.00.0138
Date: Wed, 19 Nov 2025 10:55:50 +0000
Message-ID: <456760.rc2541504353@nixpkgs.nixlore.dev>
In-Reply-To: <456760.patch.65ab58ecfd3e@nixpkgs.nixlore.dev>
References: <456760@nixpkgs.nixlore.dev> <456760.patch.65ab58ecfd3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456760#discussion_r2541504353
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mathpix-snipping-tool/package.nix b/pkgs/by-name/ma/mathpix-snipping-tool/package.nix
> @@ -2,32 +2,40 @@
> [...]
>  
>    meta = with lib; {
>      description = "OCR tool to convert pictures to LaTeX";
>      homepage = "https://mathpix.com/";
>      license = licenses.unfree;
> -    maintainers = [ maintainers.hiro98 ];
> +    maintainers = [
> +      maintainers.hiro98

@vale981 it looks like you missed the invitation to the nixpkgs-maintainers team when you became a maintainer. That's why you can't requested for review by CI on these PRs. Please consider requesting another invite, see https://github.com/NixOS/nixpkgs/tree/master/maintainers#tools-for-maintainers for details.
