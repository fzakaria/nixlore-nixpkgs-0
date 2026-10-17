From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-bilibili-stream: init at 2.1.5
Date: Sat, 17 Oct 2026 12:15:03 +0000
Message-ID: <574725.rc4302623422@nixpkgs.nixlore.dev>
In-Reply-To: <574725.patch.7941e7a7854a@nixpkgs.nixlore.dev>
References: <574725@nixpkgs.nixlore.dev> <574725.patch.7941e7a7854a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574725#discussion_r4302623422
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-bilibili-stream.nix b/pkgs/applications/video/obs-studio/plugins/obs-bilibili-stream.nix
> @@ -0,0 +1,69 @@
> [...]
> +    homepage = "https://github.com/Zarosmm/obs-bilibili-stream";
> +    changelog = "https://github.com/Zarosmm/obs-bilibili-stream/releases/tag/${finalAttrs.version}";
> +    # The project's own appstream metadata declares <project_license>GPL-2.0-only</project_license>.
> +    # The LICENSE file is the stock GPLv2 text, and src/plugin-support.{h,c.in} are the
> +    # unmodified OBS plugin template (placeholders still unfilled), so the "or any later
> +    # version" wording there is boilerplate rather than the author's grant.
> +    license = lib.licenses.gpl2Only;
> +    # A plugin cannot be built where its host cannot: obs-studio has no riscv64.

```suggestion
```
