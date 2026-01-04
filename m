From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wmiexec-pro: init at 0.4.1-unstable-2026-03-24
Date: Sun, 04 Jan 2026 23:41:57 +0000
Message-ID: <459107.rc2660012482@nixpkgs.nixlore.dev>
In-Reply-To: <459107.patch.f0b201b2e360@nixpkgs.nixlore.dev>
References: <459107@nixpkgs.nixlore.dev> <459107.patch.f0b201b2e360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459107#discussion_r2660012482
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wm/wmiexec-pro/package.nix b/pkgs/by-name/wm/wmiexec-pro/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    mv $out/bin/wmiexec-pro{.py,}
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "New generation of wmiexec.py with AV evasion features";
> +    homepage = "https://github.com/XiaoliChan/wmiexec-Pro";

```suggestion
    homepage = "https://github.com/XiaoliChan/wmiexec-Pro";
    changelog = "https://github.com/XiaoliChan/wmiexec-Pro/releases/tag/${src.tag}";
```
