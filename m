From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.htpy: init 25.12.0
Date: Thu, 27 Nov 2025 19:21:59 +0000
Message-ID: <465708.rc2569827827@nixpkgs.nixlore.dev>
In-Reply-To: <465708.rc2569819103@nixpkgs.nixlore.dev>
References: <465708@nixpkgs.nixlore.dev> <465708.rc2569819103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465708#discussion_r2569827827
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/htpy/default.nix b/pkgs/development/python-modules/htpy/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  pythonImportsCheck = [ "htpy" ];
> +
> +  meta = with lib; {
> +    description = "Generate HTML in Python without a template language";
> +    license = licenses.mit;
> +    homepage = "https://htpy.dev";
> +    maintainers = with maintainers; [ dunderrrrrr ];
> +  };

also the [only executable](https://github.com/pelme/htpy/blob/54fc390ead71fd84265e31513d481c584473955d/pyproject.toml#L60-L61) must be set as `meta.mainProgram`
