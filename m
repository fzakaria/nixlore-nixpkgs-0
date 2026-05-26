From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunshine: 2025.924.154138 -> 2026.516.143833
Date: Tue, 26 May 2026 11:42:39 +0000
Message-ID: <521906.rc3303436942@nixpkgs.nixlore.dev>
In-Reply-To: <521906.rc3299482529@nixpkgs.nixlore.dev>
References: <521906@nixpkgs.nixlore.dev> <521906.rc3299482529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521906#discussion_r3303436942
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sunshine/package.nix b/pkgs/by-name/su/sunshine/package.nix
> @@ -60,24 +63,48 @@
> [...]
> +  version = "2026.516.143833";
>  
>    src = fetchFromGitHub {
>      owner = "LizardByte";
>      repo = "Sunshine";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-QrPfZqd9pgufohUjxlTpO6V0v7B41UrXHZaESsFjZ48=";
> +    hash = "sha256-3yuhOyW1Rqz4ddZ40z2ZzpAReZQFva0SL595XrnFB60=";

seems like a gitSubmodules problem combined with Apfs case insensitivity.... I added a separate hash for darwin
