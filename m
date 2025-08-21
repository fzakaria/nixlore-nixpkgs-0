From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fio-plot: 1.1.16
Date: Thu, 21 Aug 2025 18:32:36 +0000
Message-ID: <435004.rc2291843320@nixpkgs.nixlore.dev>
In-Reply-To: <435004.rc2290432430@nixpkgs.nixlore.dev>
References: <435004@nixpkgs.nixlore.dev> <435004.rc2290432430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435004#discussion_r2291843320
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyan3/default.nix b/pkgs/development/python-modules/pyan3/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  pythonImportsCheck = [ "pyan" ];
> +
> +  meta = {
> +    description = "Static call graph generator. The official Python 3 version.";
> +    homepage = "https://github.com/Technologicat/pyan";
> +    license = lib.licenses.gpl2;
> +    maintainers = with lib.maintainers; [ johnrichardrinehart ];
> +  };

This is a package. It does not have a mainProgram. At least not how it is used here.
