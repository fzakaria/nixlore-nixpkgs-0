From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 0.6.0 -> 0.7.0
Date: Fri, 23 Oct 2026 20:03:10 +0000
Message-ID: <577927.rc4363732554@nixpkgs.nixlore.dev>
In-Reply-To: <577927.patch.b4e168270873@nixpkgs.nixlore.dev>
References: <577927@nixpkgs.nixlore.dev> <577927.patch.b4e168270873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577927#discussion_r4363732554
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -267,7 +261,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
>      "test-download-model"
>      "test-arg-parser"
>      "test-thread-safety"
> -    "test-state-restore-fragmented"
> +    "test-llama-context-model"

Conditionals, but whatever
