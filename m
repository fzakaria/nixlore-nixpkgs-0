From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] espeak-ng: add maintainer C4N-6 and iedame
Date: Thu, 22 Oct 2026 22:39:32 +0000
Message-ID: <577549.rc4354272620@nixpkgs.nixlore.dev>
In-Reply-To: <577549.patch.f90fcf349302@nixpkgs.nixlore.dev>
References: <577549@nixpkgs.nixlore.dev> <577549.patch.f90fcf349302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577549#discussion_r4354272620
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/espeak-ng/package.nix b/pkgs/by-name/es/espeak-ng/package.nix
> @@ -141,7 +141,11 @@ stdenv.mkDerivation rec {
>      homepage = "https://github.com/espeak-ng/espeak-ng";
>      changelog = "https://github.com/espeak-ng/espeak-ng/blob/${src.rev}/ChangeLog.md";
>      license = lib.licenses.gpl3Plus;
> -    maintainers = with lib.maintainers; [ aske ];
> +    maintainers = with lib.maintainers; [
> +      aske
> +      C4N-4

```suggestion
      C4N-6
```
