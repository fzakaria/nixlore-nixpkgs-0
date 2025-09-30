From: "Lunkentuss" <Lunkentuss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tfctl: init at 0.16.5
Date: Tue, 30 Sep 2025 20:51:30 +0000
Message-ID: <447549.rc2392806095@nixpkgs.nixlore.dev>
In-Reply-To: <447549.rc2392759679@nixpkgs.nixlore.dev>
References: <447549@nixpkgs.nixlore.dev> <447549.rc2392759679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447549#discussion_r2392806095
X-GitHub-Login: Lunkentuss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7064,6 +7064,8 @@ with pkgs;
>    texinfo = texinfo7;
>    texinfoInteractive = texinfo.override { interactive = true; };
>  
> +  tfctl = callPackage ../applications/networking/cluster/tfctl { };
> +

5faba5606875ce12377ec9c7380537dbfeefea2e
