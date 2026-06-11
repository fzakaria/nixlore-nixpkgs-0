From: "Kaydax" <Kaydax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Thu, 11 Jun 2026 21:16:13 +0000
Message-ID: <461881.c4685163133@nixpkgs.nixlore.dev>
In-Reply-To: <461881@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#issuecomment-4685163133
X-GitHub-Login: Kaydax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Got it to build with the patch, thanks for the work!
> 
> Vanilla and stable mc launches, but [gregtech modpack beta 2.9](https://downloads.gtnewhorizons.com/Multi_mc_downloads/betas/GT_New_Horizons_2.9.0-beta-1_Java_17-25.zip) (link to multimc zip) gives me:
> 
> [...]
> 
> I'm not sure if it's just the modpack (it is a beta!) but given the similarity to the above, that I can't see anything with a cursory search of upstream issues, and prior occurrences of this kind of thing turning out to be nix related I thought I'd drop this here in case it recognizably is an issue with this package.

Somehow you are missing the opengl driver libraries in the polymc environment. I don't use nix so I'm not sure how to fix it but this issue usually always happens when OpenGL isn't available... else if you are using wayland this does tend to happen randomly on newer lwjgl. You could also try the normal lwjgl 2 version of GTNH and see if that fixes the crash
