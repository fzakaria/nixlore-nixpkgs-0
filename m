From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n2-as-ninja: init
Date: Sun, 05 Oct 2025 07:53:34 +0000
Message-ID: <448640.rc2404338528@nixpkgs.nixlore.dev>
In-Reply-To: <448640.patch.a9255da9404e@nixpkgs.nixlore.dev>
References: <448640@nixpkgs.nixlore.dev> <448640.patch.a9255da9404e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448640#discussion_r2404338528
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/n2/n2-as-ninja/package.nix b/pkgs/by-name/n2/n2-as-ninja/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  {
> +    inherit pname version;
> +
> +    passthru.unwrapped = n2;
> +
> +    meta = n2.meta // {
> +      inherit mainProgram;
> +      descripton = "n2 as a drop-in replacement for ninja";

```suggestion
      description = "n2 as a drop-in replacement for ninja";
```
watch out for typos (and pay attention to CI)
