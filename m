From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] natscli: 0.2.2 -> 0.3.0
Date: Wed, 08 Oct 2025 06:36:51 +0000
Message-ID: <449585.rc2412723471@nixpkgs.nixlore.dev>
In-Reply-To: <449585@nixpkgs.nixlore.dev>
References: <449585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449585#discussion_r2412723471
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/natscli/package.nix b/pkgs/by-name/na/natscli/package.nix
> @@ -2,40 +2,35 @@
> [...]
>  
>    ldflags = [
>      "-s"
>      "-w"
>      "-X=main.version=${version}"
>    ];
>  
> -  nativeInstallCheckInputs = [ versionCheckHook ];

Why is this removed?
