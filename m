From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] defold: init at 1.14.2
Date: Mon, 10 Nov 2025 04:25:48 +0000
Message-ID: <459070.rc2508672316@nixpkgs.nixlore.dev>
In-Reply-To: <459070.patch.af7cd7ce1552@nixpkgs.nixlore.dev>
References: <459070@nixpkgs.nixlore.dev> <459070.patch.af7cd7ce1552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459070#discussion_r2508672316
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20251110042548.6sF9GNl9s-TTQadQq0o0NTQ8oexGFE7mqkfLtXoV-BU@z>

> diff --git a/pkgs/by-name/de/defold/package.nix b/pkgs/by-name/de/defold/package.nix
> @@ -0,0 +1,162 @@
> [...]
> +    license = lib.licenses.free;
> +    longDescription = ''
> +      Defold is a completely free to use game engine for development of desktop, mobile, console and web games.
> +    '';
> +    sourceProvenance = with lib.sourceTypes; [
> +      binaryBytecode
> +      binaryNativeCode
> +    ];

Can we build this from source instead?
