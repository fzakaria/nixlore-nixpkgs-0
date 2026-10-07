From: "aviallon" <aviallon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whisper-cpp: 1.9.2 -> 1.9.5
Date: Wed, 07 Oct 2026 11:47:34 +0000
Message-ID: <571274.rc4206481445@nixpkgs.nixlore.dev>
In-Reply-To: <571274.patch.c75ae60efc3c@nixpkgs.nixlore.dev>
References: <571274@nixpkgs.nixlore.dev> <571274.patch.c75ae60efc3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571274#discussion_r4206481445
X-GitHub-Login: aviallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whisper-cpp/package.nix b/pkgs/by-name/wh/whisper-cpp/package.nix
> @@ -78,16 +78,25 @@ let
>      vulkan-loader
>    ];
>  
> +  # whisper-talk-llama fetches llama.cpp at configure time. Keep the tag in

No need to duplicate a llama.cpp entry like that.
