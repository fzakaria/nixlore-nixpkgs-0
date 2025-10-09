From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprqt6engine: init at 0.1.0
Date: Thu, 09 Oct 2025 04:42:31 +0000
Message-ID: <437798.rc2415553192@nixpkgs.nixlore.dev>
In-Reply-To: <437798.patch.d704fc68be07@nixpkgs.nixlore.dev>
References: <437798@nixpkgs.nixlore.dev> <437798.patch.d704fc68be07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437798#discussion_r2415553192
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprqt6engine/package.nix b/pkgs/by-name/hy/hyprqt6engine/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  pname = "hyprqt6engine";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "hyprwm";
> +    repo = "hyprqt6engine";
> +    rev = "v${finalAttrs.version}";
> +    sha256 = "sha256-WSUMQmfVlpz31o2Tgfue0jnVRCeTrRi3Cy6s2/o8hzQ=";

```suggestion
    hash = "sha256-WSUMQmfVlpz31o2Tgfue0jnVRCeTrRi3Cy6s2/o8hzQ=";
```
