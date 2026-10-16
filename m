From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ndi: replace/rename from ndi-6
Date: Fri, 16 Oct 2026 18:27:36 +0000
Message-ID: <558084.rc4297986217@nixpkgs.nixlore.dev>
In-Reply-To: <558084.patch.299cfaedab70@nixpkgs.nixlore.dev>
References: <558084@nixpkgs.nixlore.dev> <558084.patch.299cfaedab70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558084#discussion_r4297986217
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nd/ndi/update.py b/pkgs/by-name/nd/ndi/update.py
> @@ -22,7 +22,7 @@
>  def find_version_json() -> str:
>      if FLAG_out.value:
>          return FLAG_out.value
> -    try_paths = ["pkgs/development/libraries/ndi/version.json", "version.json"]
> +    try_paths = ["pkgs/by-name/nd/ndi-6/version.json", "version.json"]

```suggestion
    try_paths = ["pkgs/by-name/nd/ndi/version.json", "version.json"]
```
