From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nitrolaunch: init at 0.28.0
Date: Sat, 03 Jan 2026 22:53:46 +0000
Message-ID: <476478.rc2659196320@nixpkgs.nixlore.dev>
In-Reply-To: <476478.patch.a6d325dca43d@nixpkgs.nixlore.dev>
References: <476478@nixpkgs.nixlore.dev> <476478.patch.a6d325dca43d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476478#discussion_r2659196320
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nitrolaunch-cli-unwrapped/package.nix b/pkgs/by-name/ni/nitrolaunch-cli-unwrapped/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A fast, extensible, and powerful Minecraft launcher";
> +    homepage = "https://github.com/Nitrolaunch/nitrolaunch";
> +    license = licenses.gpl3;
> +    mainProgram = "nitro";
> +    maintainers = with maintainers; [ squawkykaka ];
> +  };

```suggestion
  meta = {
    description = "Fast, extensible, and powerful Minecraft launcher";
    homepage = "https://github.com/Nitrolaunch/nitrolaunch";
    license = licenses.gpl3;
    mainProgram = "nitro";
    maintainers = with maintainers; [ squawkykaka ];
  };
```
