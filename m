From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.05] oxidized: fix ssh support
Date: Tue, 09 Sep 2025 12:50:02 +0000
Message-ID: <440925.rc2333454139@nixpkgs.nixlore.dev>
In-Reply-To: <440925.rc2330211339@nixpkgs.nixlore.dev>
References: <440925@nixpkgs.nixlore.dev> <440925.rc2330211339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440925#discussion_r2333454139
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ox/oxidized/package.nix b/pkgs/by-name/ox/oxidized/package.nix
> @@ -16,14 +27,58 @@ bundlerApp {
>      "oxs"
>    ];
>  
> -  passthru.updateScript = bundlerUpdateScript "oxidized";
> +  gemConfig = {

Hi, 

I've been wondering for several weeks what the best method was to fix the problem. So i found this solution. 
Thank you a lot for sharing your solution. 

Best Regards
