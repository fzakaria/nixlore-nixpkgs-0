From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cleanuparr: init at 2.10.12
Date: Sat, 14 Nov 2026 02:29:06 +0000
Message-ID: <561246.rc4570945622@nixpkgs.nixlore.dev>
In-Reply-To: <561246.rc4248081999@nixpkgs.nixlore.dev>
References: <561246@nixpkgs.nixlore.dev> <561246.rc4248081999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561246#discussion_r4570945622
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

I've opened an issue upstream requesting the license, in the meantime, I've set it to unfree
