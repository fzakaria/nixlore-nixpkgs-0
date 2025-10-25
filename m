From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] knobkraft-orm: init at 2.7.1
Date: Sat, 25 Oct 2025 01:49:29 +0000
Message-ID: <454672.rc2462341144@nixpkgs.nixlore.dev>
In-Reply-To: <454672@nixpkgs.nixlore.dev>
References: <454672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454672#discussion_r2462341144
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/knobkraft-orm/default.nix b/pkgs/applications/audio/knobkraft-orm/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +    homepage = "https://github.com/christofmuc/KnobKraft-orm";
> +    description = "Modern FOSS MIDI Sysex Librarian";
> +    mainProgram = "KnobKraftOrm";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [
> +      backtail
> +    ];
> +    platforms = platforms.linux;

```suggestion
    platforms = lib.platforms.linux;
```
