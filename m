From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rosec: init at 0.0.28
Date: Thu, 20 Aug 2026 18:32:42 +0000
Message-ID: <519494.rc3824318292@nixpkgs.nixlore.dev>
In-Reply-To: <519494.rc3814892858@nixpkgs.nixlore.dev>
References: <519494@nixpkgs.nixlore.dev> <519494.rc3814892858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519494#discussion_r3824318292
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10910,4 +10910,11 @@ with pkgs;
>    };
>  
>    feishin-web = feishin.override { webVersion = true; };
> +  rosecFull = pkgs.rosec.override {

I did want to do this but when I checked there was no such order. I will just sort it with the best effort, but if you have a specific line in mind I'd like to use that.
