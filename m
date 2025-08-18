From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt-material: modernize, fix
Date: Mon, 18 Aug 2025 10:35:55 +0000
Message-ID: <434692.rc2282011718@nixpkgs.nixlore.dev>
In-Reply-To: <434692.rc2281953558@nixpkgs.nixlore.dev>
References: <434692@nixpkgs.nixlore.dev> <434692.rc2281953558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434692#discussion_r2282011718
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qt-material/default.nix b/pkgs/development/python-modules/qt-material/default.nix
> @@ -1,28 +1,33 @@
> [...]
>  
> -  meta = with lib; {
> +  meta = {
>      description = "Material inspired stylesheet for PySide2, PySide6, PyQt5 and PyQt6";
> -    homepage = "https://github.com/UN-GCPDS/qt-material";
> -    license = licenses.bsd2;
> -    maintainers = with maintainers; [ _999eagle ];
> +    homepage = "https://github.com/qt-material/qt-material";

huh, good catch, no idea how that happened. Copy-paste error probably, will fix
