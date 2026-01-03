From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.supabase-auth: init at 2.28.0
Date: Sat, 03 Jan 2026 22:50:51 +0000
Message-ID: <476518.rc2659195067@nixpkgs.nixlore.dev>
In-Reply-To: <476518.patch.6cda949dc25c@nixpkgs.nixlore.dev>
References: <476518@nixpkgs.nixlore.dev> <476518.patch.6cda949dc25c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476518#discussion_r2659195067
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/supabase-auth/default.nix b/pkgs/development/python-modules/supabase-auth/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +      --replace 'uv_build>=0.8.3,<0.9.0' 'uv_build>=0.8.3,<0.10.0'
> +  '';
> +
> +  meta = with lib; {
> +    description = "Python client library for Supabase Auth (supabase_auth)";
> +    homepage = "https://github.com/supabase/supabase-py/";
> +    license = licenses.mit;
> +  };

```suggestion
  meta = {
    description = "Client library for Supabase Auth";
    homepage = "https://github.com/supabase/supabase-py/";
    maintainers = [ ];
    license = lib.licenses.mit;
  };
```
Consider also adding yourself within the maintainers.
Read https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md for more info on how to add yourself
