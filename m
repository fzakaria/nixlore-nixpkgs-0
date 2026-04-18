From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easylpac: init at 0.8.0.2
Date: Sat, 18 Apr 2026 15:18:44 +0000
Message-ID: <511079.rc3105387998@nixpkgs.nixlore.dev>
In-Reply-To: <511079.rc3104993914@nixpkgs.nixlore.dev>
References: <511079@nixpkgs.nixlore.dev> <511079.rc3104993914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511079#discussion_r3105387998
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/easylpac/package.nix b/pkgs/by-name/ea/easylpac/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +  meta = {
> +    description = "GUI frontend for lpac, a C-based eUICC LPA";
> +    homepage = "https://github.com/creamlike1024/EasyLPAC";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ stargate01 ];
> +    mainProgram = "EasyLPAC";
> +    platforms = lib.platforms.linux;

I don't have a mac to test with, but I have added `platforms.darwin` .
