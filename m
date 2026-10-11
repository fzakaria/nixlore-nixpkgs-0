From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.frigidaire: 0.1.43 -> 1.0.0b2
Date: Sun, 11 Oct 2026 22:52:39 +0000
Message-ID: <563280.rc4243590843@nixpkgs.nixlore.dev>
In-Reply-To: <563280.patch.2469bcd2e5e0@nixpkgs.nixlore.dev>
References: <563280@nixpkgs.nixlore.dev> <563280.patch.2469bcd2e5e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563280#discussion_r4243590843
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/frigidaire/package.nix b/pkgs/servers/home-assistant/custom-components/frigidaire/package.nix
> @@ -7,13 +7,13 @@
> [...]
> +  version = "1.0.0b2";
>  
>    src = fetchFromGitHub {
>      inherit owner;
>      repo = "home-assistant-frigidaire";
>      tag = version;
> -    hash = "sha256-l3ToL4UYWHY7FSCjqDU26K1MG2dPUabUpiW6KuPz75g=";
> +    hash = "sha256-t5NgHh96Chyz8u1djcopEfkHLIhmnEqQYoQ/GzzrbXE=";

```suggestion
    hash = "sha256-H6sxDuxD4nellREtpsMGJyrYbxj42WM477WSz/qQ8Jo=";
```
