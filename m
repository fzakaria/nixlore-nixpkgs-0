From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaimgui: init at 0.10.0.2
Date: Sat, 22 Nov 2025 15:56:38 +0000
Message-ID: <464016.rc2553210398@nixpkgs.nixlore.dev>
In-Reply-To: <464016.patch.c2e057c630e0@nixpkgs.nixlore.dev>
References: <464016@nixpkgs.nixlore.dev> <464016.patch.c2e057c630e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464016#discussion_r2553210398
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reaimgui/package.nix b/pkgs/by-name/re/reaimgui/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +  meta = {
> +    description = "ReaScript binding and REAPER backend for the Dear ImGui toolkit";
> +    homepage = "https://github.com/cfillion/reaimgui";
> +    platforms = lib.platforms.linux;
> +    license = [
> +      lib.licenses.lgpl3
> +      lib.licenses.gpl3
> +    ];

```suggestion
    license = lib.licenses.lgpl3Plus;
```

https://github.com/cfillion/reaimgui/blob/cd254c03d221e9735cc8358726a31c915637b9d5/api/window.cpp#L600

I don't know why they put that gpl3 file there, you can ask the author
