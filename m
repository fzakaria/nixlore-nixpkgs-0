From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisper-cpp: add optional FFmpeg support
Date: Fri, 21 Nov 2025 17:14:31 +0000
Message-ID: <463682.rc2550455504@nixpkgs.nixlore.dev>
In-Reply-To: <463682.rc2549983814@nixpkgs.nixlore.dev>
References: <463682@nixpkgs.nixlore.dev> <463682.rc2549983814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463682#discussion_r2550455504
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/llama-swap.nix b/nixos/modules/services/networking/llama-swap.nix
> @@ -112,6 +112,7 @@ in
>          ProtectProc = "invisible";
>          ProtectHostname = true;
>          ProcSubset = "pid";
> +        WorkingDirectory = "/tmp";

Good idea. Done !
