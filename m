From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tirith: 0.2.12 -> 0.3.1
Date: Mon, 11 May 2026 09:39:17 +0000
Message-ID: <518701.rc3217781282@nixpkgs.nixlore.dev>
In-Reply-To: <518701.rc3217414029@nixpkgs.nixlore.dev>
References: <518701@nixpkgs.nixlore.dev> <518701.rc3217414029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518701#discussion_r3217781282
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tirith/package.nix b/pkgs/by-name/ti/tirith/package.nix
> @@ -8,21 +8,26 @@
> [...]
>  
>    cargoBuildFlags = [
>      "-p"
>      "tirith"
>    ];
>  
> +  postPatch = ''
> +    # The bash_preexec_enforce tests require a shell with job control

Its all tests in that file that would fail.
