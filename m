From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taskwarrior3: 3.4.1 -> 3.4.2
Date: Tue, 21 Oct 2025 18:15:54 +0000
Message-ID: <454163.rc2449284612@nixpkgs.nixlore.dev>
In-Reply-To: <454163.patch.f11a23da215b@nixpkgs.nixlore.dev>
References: <454163@nixpkgs.nixlore.dev> <454163.patch.f11a23da215b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454163#discussion_r2449284612
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taskwarrior3/package.nix b/pkgs/by-name/ta/taskwarrior3/package.nix
> @@ -46,6 +47,9 @@ stdenv.mkDerivation (finalAttrs: {
>    postUnpack = ''
>      export CARGO_HOME=$PWD/.cargo
>    '';
> +  cmakeFlags = [
> +    (lib.cmakeBool "SYSTEM_CORROSION" true)

I'll give the other maintainers a chance to reply to this somewhat superficial choice.
