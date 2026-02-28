From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] edhm-ui: init at 3.0.63
Date: Sat, 28 Feb 2026 22:59:16 +0000
Message-ID: <482955.rc2867994128@nixpkgs.nixlore.dev>
In-Reply-To: <482955.rc2867982414@nixpkgs.nixlore.dev>
References: <482955@nixpkgs.nixlore.dev> <482955.rc2867982414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482955#discussion_r2867994128
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edhm-ui/package.nix b/pkgs/by-name/ed/edhm-ui/package.nix
> @@ -0,0 +1,151 @@
> [...]
> +    homepage = "https://github.com/BlueMystical/EDHM_UI";
> +    license = [
> +      lib.licenses.gpl3Only
> +      {
> +        shortName = "edhm-custom";
> +        fullName = "EDHM Custom Restrictive License - Non-redistributable";
> +        free = false;
> +        redistributable = false;

I've clarified the comment.
