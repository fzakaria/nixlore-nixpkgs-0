From: "hauntedcupoftea" <hauntedcupoftea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11
Date: Tue, 12 May 2026 11:56:23 +0000
Message-ID: <510962.c4430241470@nixpkgs.nixlore.dev>
In-Reply-To: <510962@nixpkgs.nixlore.dev>
References: <510962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510962#issuecomment-4430241470
X-GitHub-Login: hauntedcupoftea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ran into this same issue on unstable with `hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.beta;` and then later found out that this is because beta is behind stable right now. So as of posting this if anyone else is on the proprietary beta driver experiencing this the fix is to change to stable.

https://github.com/user-attachments/assets/23a5e26e-1ba9-4ba6-9661-31a454638d7e

https://github.com/user-attachments/assets/7142b7bc-36e4-44a2-9a89-12fef9338d6e
