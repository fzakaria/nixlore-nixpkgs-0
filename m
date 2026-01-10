From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] constrict: init at 25.12.1
Date: Sat, 10 Jan 2026 13:05:30 +0000
Message-ID: <478601.rc2678639822@nixpkgs.nixlore.dev>
In-Reply-To: <478601.rc2678618912@nixpkgs.nixlore.dev>
References: <478601@nixpkgs.nixlore.dev> <478601.rc2678618912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478601#discussion_r2678639822
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gs/gst-thumbnailers/package.nix b/pkgs/by-name/gs/gst-thumbnailers/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    )
> +  '';
> +
> +  meta = {
> +    description = "Generate thumbnailer for video and audio files";
> +    homepage = "https://gitlab.gnome.org/GNOME/gst-thumbnailers";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = [ lib.maintainers.aleksana ];

No, this is not a [gnome circle app or component](https://circle.gnome.org/)
