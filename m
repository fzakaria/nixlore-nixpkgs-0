From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam: adding assertion for use of googleAuthenticator
Date: Sun, 08 Feb 2026 20:01:41 +0000
Message-ID: <483040.rc2779770503@nixpkgs.nixlore.dev>
In-Reply-To: <483040.rc2768256043@nixpkgs.nixlore.dev>
References: <483040@nixpkgs.nixlore.dev> <483040.rc2768256043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483040#discussion_r2779770503
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -2229,6 +2229,16 @@ in
>  
>    config = {
>      assertions = [
> +      {
> +        assertion =
> +          (config.security.pam.services.sshd.googleAuthenticator.enable or false)

Will fix!
