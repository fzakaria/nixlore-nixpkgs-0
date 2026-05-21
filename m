From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] utils: init genSecretsReplacement
Date: Thu, 21 May 2026 21:35:12 +0000
Message-ID: <503858.rc3284495303@nixpkgs.nixlore.dev>
In-Reply-To: <503858.rc3255342098@nixpkgs.nixlore.dev>
References: <503858@nixpkgs.nixlore.dev> <503858.rc3255342098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503858#discussion_r3284495303
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/secrets.section.md b/doc/functions/secrets.section.md
> @@ -0,0 +1,237 @@
> [...]
> +{
> +  options.services.myservice = {
> +    settings = mkOption {
> +      type = types.submodule {
> +        freeformType = settingsFormat.type;
> +      };
> +      default = { };
> +    };

I added some copy/pastable documention.
