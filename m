From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] maintainers: add jeyemwey; python3Packages.pysim: update; python3Packages.{pyosmocom,smpp-twisted3,cmd2_3}: init
Date: Sat, 14 Nov 2026 20:38:36 +0000
Message-ID: <579111.rc4575551554@nixpkgs.nixlore.dev>
In-Reply-To: <579111.patch.a4f7678f4a8c@nixpkgs.nixlore.dev>
References: <579111@nixpkgs.nixlore.dev> <579111.patch.a4f7678f4a8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579111#discussion_r4575551554
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysim/default.nix b/pkgs/development/python-modules/pysim/default.nix
> @@ -1,68 +1,86 @@
> [...]
>    postPatch = ''
> -    substituteInPlace setup.py --replace 'smpp.pdu @ git+https://github.com/hologram-io/smpp.pdu' 'smpp.pdu'
> +    substituteInPlace setup.py --replace-fail 'smpp.pdu @ git+https://github.com/hologram-io/smpp.pdu' 'smpp.pdu'
>    '';
>  
>    nativeBuildInputs = [ setuptools ];
>  
>    propagatedBuildInputs = [

```suggestion
  dependencies = [
```
