From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.supabase-auth: init at 2.28.0
Date: Sun, 18 Jan 2026 19:23:09 +0000
Message-ID: <476518.rc2702661099@nixpkgs.nixlore.dev>
In-Reply-To: <476518.patch.6cda949dc25c@nixpkgs.nixlore.dev>
References: <476518@nixpkgs.nixlore.dev> <476518.patch.6cda949dc25c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476518#discussion_r2702661099
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/supabase-auth/default.nix b/pkgs/development/python-modules/supabase-auth/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "supabase_auth" ];
> +
> +  meta = {
> +    description = "Client library for Supabase Auth";
> +    homepage = "https://github.com/supabase/supabase-py/";
> +    changelog = "https://github.com/supabase/supabase-py/blob/v${version}/CHANGELOG.md";


```suggestion
    changelog = "https://github.com/supabase/supabase-py/blob/${src.tag}/CHANGELOG.md";
```
