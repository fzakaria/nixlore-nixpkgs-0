From: "aviallon" <aviallon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisper-cpp: add optional FFmpeg support
Date: Fri, 21 Nov 2025 14:40:34 +0000
Message-ID: <463682.rc2549983814@nixpkgs.nixlore.dev>
In-Reply-To: <463682.r3493047906@nixpkgs.nixlore.dev>
References: <463682@nixpkgs.nixlore.dev> <463682.r3493047906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463682#discussion_r2549983814
X-GitHub-Login: aviallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/llama-swap.nix b/nixos/modules/services/networking/llama-swap.nix
> @@ -112,6 +112,7 @@ in
>          ProtectProc = "invisible";
>          ProtectHostname = true;
>          ProcSubset = "pid";
> +        WorkingDirectory = "/tmp";

Please don't change another module in a whisper-cpp PR.
