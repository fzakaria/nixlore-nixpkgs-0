From: "abcsds" <abcsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labrecorder: init at 1.17.1
Date: Tue, 30 Jun 2026 08:33:03 +0000
Message-ID: <496260.rc3497308795@nixpkgs.nixlore.dev>
In-Reply-To: <496260.rc3495050209@nixpkgs.nixlore.dev>
References: <496260@nixpkgs.nixlore.dev> <496260.rc3495050209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496260#discussion_r3497308795
X-GitHub-Login: abcsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/labrecorder/package.nix b/pkgs/by-name/la/labrecorder/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    })
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 ./LabRecorder    $out/bin/LabRecorder
> +    install -Dm755 ./LabRecorderCLI $out/bin/LabRecorderCLI

Added them.
