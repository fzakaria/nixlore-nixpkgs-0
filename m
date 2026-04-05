From: "grandjeanlab" <grandjeanlab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octobot: init at 2.1.1
Date: Sun, 05 Apr 2026 13:09:46 +0000
Message-ID: <506272.rc3036846168@nixpkgs.nixlore.dev>
In-Reply-To: <506272.rc3035024347@nixpkgs.nixlore.dev>
References: <506272@nixpkgs.nixlore.dev> <506272.rc3035024347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506272#discussion_r3036846168
X-GitHub-Login: grandjeanlab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/octobot-bin/package.nix b/pkgs/by-name/oc/octobot-bin/package.nix

Hi, I am looking at it today. I seems I would have to co-package another 4-5 python packages from the software developer to make it work.  

https://github.com/Drakkar-Software/OctoBot-Commons
https://github.com/Drakkar-Software/OctoBot-Trading/
https://github.com/Drakkar-Software/OctoBot-tentacles-manager
https://github.com/Drakkar-Software/trading-backend

I am happy to do so, but i would like to get your opinion if it makes more sense to go this route, or use the provided binary? I am a bit concerned that the python packages in nixpkgs won't be the exact version in the requirements.txt. 
 
and if I add all these, I should all add to this PR, right?
