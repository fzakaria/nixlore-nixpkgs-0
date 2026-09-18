From: "LinuxWhatA" <LinuxWhatA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-applet-netspeed-widget: init at 3.1
Date: Fri, 18 Sep 2026 18:04:18 +0000
Message-ID: <558217.rc4049368462@nixpkgs.nixlore.dev>
In-Reply-To: <558217.patch.b918950307d6@nixpkgs.nixlore.dev>
References: <558217@nixpkgs.nixlore.dev> <558217.patch.b918950307d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558217#discussion_r4049368462
X-GitHub-Login: LinuxWhatA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plasma-applet-netspeed-widget/package.nix b/pkgs/by-name/pl/plasma-applet-netspeed-widget/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  '';
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    changelog = "https://github.com/dfaust/plasma-applet-netspeed-widget/blob/${finalAttrs.src.rev}/ChangeLog";

```suggestion
    changelog = "https://github.com/dfaust/plasma-applet-netspeed-widget/blob/${finalAttrs.src.tag}/ChangeLog";
```
