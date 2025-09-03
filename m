From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] previous: init at 3.9
Date: Wed, 03 Sep 2025 01:34:19 +0000
Message-ID: <439581.rc2317548610@nixpkgs.nixlore.dev>
In-Reply-To: <439581.patch.b0abc42b7fbb@nixpkgs.nixlore.dev>
References: <439581@nixpkgs.nixlore.dev> <439581.patch.b0abc42b7fbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439581#discussion_r2317548610
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/previous/package.nix b/pkgs/by-name/pr/previous/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  meta = with lib; {
> +    description = "NeXT Computer emulator (Previous) built from SVN trunk";
> +    homepage = "https://sourceforge.net/projects/previous/";
> +    license = licenses.gpl2;
> +    maintainers = with maintainers; [ tesuji ];
> +    platforms = platforms.linux;
> +    mainProgram = "previous";
> +  };

```suggestion
  meta = {
    description = "NeXT computer hardware emulator";
    homepage = "https://previous.unixdude.net/";
    downloadPage = "https://sourceforge.net/projects/previous/";
    license = lib.licenses.gpl2Plus;
    maintainers = with lib.maintainers; [ tesuji ];
    platforms = lib.platforms.linux;
    mainProgram = "previous";
  };
```
