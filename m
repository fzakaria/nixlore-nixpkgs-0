From: "juliadin" <juliadin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sdrpp: core dump during start
Date: Fri, 05 Dec 2025 17:35:24 +0000
Message-ID: <467610.c3617839488@nixpkgs.nixlore.dev>
In-Reply-To: <467610@nixpkgs.nixlore.dev>
References: <467610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467610#issuecomment-3617839488
X-GitHub-Login: juliadin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, thanks again for looking into it. here is the configuration as generated, unmodified.

I deleted the file that was there and started the application to create a new one, t is attached. 
As you see, the /home/julia is not in the config file and seems to be added by the app? 

Hardcoding the derivation path (`/nix/store/2r8nlbkwfc2fpc8s129acrjx798igvsg-sdrpp-1.2.1-unstable-2025-10-09`) as you hinted at makes the application start up - some plugins are not found but I don't know if that's expected. 

[config.json](https://github.com/user-attachments/files/23966687/config.json)
