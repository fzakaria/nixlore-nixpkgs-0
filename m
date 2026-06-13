From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] music-assistant: 2.8.7 -> 2.9.4
Date: Sat, 13 Jun 2026 21:09:37 +0000
Message-ID: <523179.rc3408612007@nixpkgs.nixlore.dev>
In-Reply-To: <523179.r4432123946@nixpkgs.nixlore.dev>
References: <523179@nixpkgs.nixlore.dev> <523179.r4432123946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523179#discussion_r3408612007
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sendspin/default.nix b/pkgs/development/python-modules/sendspin/default.nix
> @@ -45,20 +46,23 @@ buildPythonPackage (finalAttrs: {
> [...]
>    pythonImportsCheck = [ "sendspin" ];
>  
>    disabledTests = [
> -    #  AssertionError: assert None == (1, 'Digital')
> -    "test_alsa_available_for_hw_device_with_mixer"
> -    "test_hifiberry_dac_discovery"
> +    # ConnectionRefusedError: [Errno 111] Connect call failed ('127.0.0.1', 19800)
> +    "test_multi_worker_starts_and_serves_status"

What is supposed to listen here? Are we missing anything?
