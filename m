From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cleanuparr: init at 2.10.12
Date: Mon, 19 Oct 2026 00:17:38 +0000
Message-ID: <561246.rc4309390719@nixpkgs.nixlore.dev>
In-Reply-To: <561246.rc4248081999@nixpkgs.nixlore.dev>
References: <561246@nixpkgs.nixlore.dev> <561246.rc4248081999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561246#discussion_r4309390719
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cleanuparr/transmission-api-rpc.nix b/pkgs/by-name/cl/cleanuparr/transmission-api-rpc.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  dontPublish = true;
> +  packNupkg = true;
> +
> +  meta = {
> +    description = "Transmission RPC client library (Cleanuparr fork), packed for use as a local NuGet dependency";
> +    homepage = "https://github.com/Cleanuparr/Transmission.API.RPC";
> +    license = lib.licenses.mit;

Could I ask why? upstream from the fork itself the license is MIT, and then cleanuparr's license ~~is also MIT~~ its GPLv3 not MIT. given this is an integral part of cleanuparr's code base would it not make more sense to retain the MIT license, or at least use the same license as cleanuparr?
