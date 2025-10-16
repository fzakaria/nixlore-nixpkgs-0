From: "cspeardev" <cspeardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] vintagestory-server: init at 1.21.5
Date: Thu, 16 Oct 2025 14:16:35 +0000
Message-ID: <452440.rc2436130986@nixpkgs.nixlore.dev>
In-Reply-To: <452440.rc2434442444@nixpkgs.nixlore.dev>
References: <452440@nixpkgs.nixlore.dev> <452440.rc2434442444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452440#discussion_r2436130986
X-GitHub-Login: cspeardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vintagestory-server/vintagestory-server.nix b/pkgs/by-name/vi/vintagestory-server/vintagestory-server.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +    wrapProgram $out/bin/vintagestory-server \
> +      --prefix PATH : ${lib.makeBinPath [ dotnet-runtime_8 ]}
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

Addressed in commit https://github.com/NixOS/nixpkgs/pull/452440/commits/b239eebbe46f93acfd1bd91b93df6049a39f9729, "with lib;" removed and changes made where necessary to directly reference lib.
