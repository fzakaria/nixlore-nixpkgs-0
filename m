From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monologue: init at 0.4.1
Date: Tue, 24 Nov 2026 18:18:44 +0000
Message-ID: <587620.rc4684560554@nixpkgs.nixlore.dev>
In-Reply-To: <587620.patch.1c7e9fddf25a@nixpkgs.nixlore.dev>
References: <587620@nixpkgs.nixlore.dev> <587620.patch.1c7e9fddf25a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587620#discussion_r4684560554
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monologue/package.nix b/pkgs/by-name/mo/monologue/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +    ":"
> +    (lib.makeBinPath [ ffmpeg ])
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Minimal webcam and microphone recorder with a built-in trimming editor";

Changelog at `https://github.com/omacom/monologue/releases/tag/${finalAttrs.src.tag}`
