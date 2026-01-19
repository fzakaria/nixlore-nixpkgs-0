From: "Macbucheron1" <Macbucheron1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.supabase-functions: init at 2.28.0
Date: Mon, 19 Jan 2026 13:04:25 +0000
Message-ID: <476532.rc2704699453@nixpkgs.nixlore.dev>
In-Reply-To: <476532.rc2702674665@nixpkgs.nixlore.dev>
References: <476532@nixpkgs.nixlore.dev> <476532.rc2702674665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476532#discussion_r2704699453
X-GitHub-Login: Macbucheron1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/supabase-functions/default.nix b/pkgs/development/python-modules/supabase-functions/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "supabase_functions" ];
> +
> +  meta = {
> +    description = "Client library for Supabase Functions";
> +    homepage = "https://github.com/supabase/supabase-py";
> +    changelog = "https://github.com/supabase/supabase-py/blob/v${version}/CHANGELOG.md";

Is there a reason to prefer `src.tag` to `version` ? For clarity ?
