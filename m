From: "adrianiepure" <adrianiepure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-x11: Legacy 580 drivers not available
Date: Tue, 31 Mar 2026 20:27:37 +0000
Message-ID: <503740.c4165304439@nixpkgs.nixlore.dev>
In-Reply-To: <503740@nixpkgs.nixlore.dev>
References: <503740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503740#issuecomment-4165304439
X-GitHub-Login: adrianiepure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you everyone for your help on fixing this!

I can confirm legacy_580 is working on unstable.
My latest generation stopped working 5 days ago, with the boot procedure stopping at "reached target graphical interface", and I've been using the previous generation until today when I realized that it was probably an nVidia driver issue.
I looked it up and, as of the switch to 590, my card, the GTX 970, is no longer supported in the production builds and was moved to the legacy drivers. (R.I.P. to a legend!)
I switched from config.boot.kernelPackages.nvidiaPackages.production to config.boot.kernelPackages.nvidiaPackages.legacy_580 in my configuration.nix file and my latest generation is now fully functional again.
Sorry for being very verbose; I did it in hopes that if anyone else has this same issue, googling it will lead them here.
