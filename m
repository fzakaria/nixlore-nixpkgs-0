From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] losslesscut: init at 3.68.0
Date: Thu, 14 May 2026 01:50:32 +0000
Message-ID: <519226.rc3238562726@nixpkgs.nixlore.dev>
In-Reply-To: <519226.rc3237245940@nixpkgs.nixlore.dev>
References: <519226@nixpkgs.nixlore.dev> <519226.rc3237245940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519226#discussion_r3238562726
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/losslesscut/package.nix b/pkgs/by-name/lo/losslesscut/package.nix
> @@ -0,0 +1,176 @@
> [...]
> +
> +    mkdir -p $out/bin $out/share/applications
> +
> +    cp -a dist/*-unpacked/resources $out/share/losslesscut
> +
> +    ln -s -t $out/share/losslesscut/ ${lib.getExe' ffmpeg-headless "ffmpeg"} ${lib.getExe' ffmpeg-headless "ffprobe"}
> +
> +    makeWrapper '${lib.getExe electron}' $out/bin/losslesscut \

True, I dunno why I did that. Will fix
