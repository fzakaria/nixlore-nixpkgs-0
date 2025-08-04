From: "pcboy" <pcboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oscar: add passthru.updateScript
Date: Mon, 04 Aug 2025 11:52:35 +0000
Message-ID: <430817.c3150302562@nixpkgs.nixlore.dev>
In-Reply-To: <430817@nixpkgs.nixlore.dev>
References: <430817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430817#issuecomment-3150302562
X-GitHub-Login: pcboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI: nixpkgs-update is working
> 
> https://nixpkgs-update-logs.nix-community.org/oscar/2025-07-29.log #429298

Oh so the nix-update-script is actually not necessary is what you are saying?  
I'm confused because the latest tag is [1.6.1](https://gitlab.com/CrimsonNape/OSCAR-code/-/tree/v1.6.1) while the version on nixpkgs master is [1.6.0](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/os/oscar/package.nix#L10) and I updated the latest two versions ([2](https://github.com/NixOS/nixpkgs/commit/f7388bc3a8ee43147ac99ede06162b846fb38b9b) [3](https://github.com/NixOS/nixpkgs/commit/7332711cef59c81020a83c855fa764883175bb82)) manually. What is the cron schedule for that nixpkgs-update? :thinking: 

I made the suggested changes btw. But if the `passthru.updateScript` is actually not necessary I'm fine to close too. Just curious to know when the update is being triggered.
