From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diskonaut-ng: init at 0.13.2
Date: Sun, 22 Feb 2026 09:30:47 +0000
Message-ID: <465532.rc2837445501@nixpkgs.nixlore.dev>
In-Reply-To: <465532@nixpkgs.nixlore.dev>
References: <465532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465532#discussion_r2837445501
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/diskonaut/package.nix b/pkgs/by-name/di/diskonaut/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  # 1 passed; 44 failed https://hydra.nixos.org/build/148943783/nixlog/1
> +  doCheck = !stdenv.hostPlatform.isDarwin;
> +
> +  meta = with lib; {
> +    description = "Terminal disk space navigator";
> +    homepage = "https://github.com/neunenak/diskonaut";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [

```suggestion
    maintainers = with lib.maintainers; [
```
