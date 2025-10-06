From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samira: init at 0.5.1
Date: Mon, 06 Oct 2025 03:59:05 +0000
Message-ID: <448968.rc2404883123@nixpkgs.nixlore.dev>
In-Reply-To: <448968.patch.a3542b9d27a6@nixpkgs.nixlore.dev>
References: <448968@nixpkgs.nixlore.dev> <448968.patch.a3542b9d27a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448968#discussion_r2404883123
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/samira/package.nix b/pkgs/by-name/sa/samira/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script;
> +
> +  meta = {
> +    description = "Steam Achievement Manager for Linux";
> +    homepage = "https://github.com/jsnli/Samira";
> +    changelog = "https://github.com/jsnli/Samira/releases/tag/v${finalAttrs.version}";
> +    licenses = [

```suggestion
    license = [
```
typo, i guess
