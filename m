From: "vale981" <vale981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mathpix-snipping-tool: 03.00.0072 -> 03.00.0138
Date: Wed, 19 Nov 2025 22:00:07 +0000
Message-ID: <456760.rc2543698778@nixpkgs.nixlore.dev>
In-Reply-To: <456760.rc2541504353@nixpkgs.nixlore.dev>
References: <456760@nixpkgs.nixlore.dev> <456760.rc2541504353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456760#discussion_r2543698778
X-GitHub-Login: vale981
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

thanks! i'll look into it
