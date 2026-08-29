From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kirocrew: init at 0.11.2
Date: Sat, 29 Aug 2026 15:36:59 +0000
Message-ID: <553381.rc3886968871@nixpkgs.nixlore.dev>
In-Reply-To: <553381.patch.ca17ae732692@nixpkgs.nixlore.dev>
References: <553381@nixpkgs.nixlore.dev> <553381.patch.ca17ae732692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553381#discussion_r3886968871
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kirocrew/package.nix b/pkgs/by-name/ki/kirocrew/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +  __structuredAttrs = true;
> +
> +  passthru = {
> +    optional-dependencies = with python3.pkgs; {
> +      voice = [
> +        boto3
> +        # amazon-transcribe not yet available in nixpkgs, so this group is
> +        # incomplete and voice support will not work with it alone.

```suggestion
        # amazon-transcribe not yet available in nixpkgs
```
