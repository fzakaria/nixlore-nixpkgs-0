From: "KyleSanderson" <KyleSanderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] intel-oneapi-toolkit: init at 2026.0.0.198, replace intel-oneapi.{base,hpc}
Date: Sat, 16 May 2026 21:50:44 +0000
Message-ID: <516662.c4468293775@nixpkgs.nixlore.dev>
In-Reply-To: <516662@nixpkgs.nixlore.dev>
References: <516662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516662#issuecomment-4468293775
X-GitHub-Login: KyleSanderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Intel twoAPI just doesn't have the same ring, it seems Intel is doing some spring cleaning with their packaging ^^
> 
> I wonder if it might make sense to have the update script try and see if all the deps are still required somehow? E.g. by building without deps and scanning the patchelf outputs Then again, that might be overkill (especially since that'd mean the update bot has to run Intel's extra slow installer)

Just noticed this hasn't landed. is there anything I can do to help?
