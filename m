From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] voiceio: init at 1.18.2
Date: Thu, 12 Nov 2026 22:12:57 +0000
Message-ID: <586055.rc4557020343@nixpkgs.nixlore.dev>
In-Reply-To: <586055.patch.c199a00ff92b@nixpkgs.nixlore.dev>
References: <586055@nixpkgs.nixlore.dev> <586055.patch.c199a00ff92b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586055#discussion_r4557020343
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/voiceio/package.nix b/pkgs/by-name/vo/voiceio/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +
> +  preFixup = ''
> +    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
> +  '';
> +
> +  passthru = {
> +    inherit systemPython;
> +  };

I have never seen this pattern used before. Is there a reason this is here?
