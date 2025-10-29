From: "schromp" <schromp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadlock-mod-manager: init at 0.10.1
Date: Wed, 29 Oct 2025 21:58:10 +0000
Message-ID: <456702.c3464293607@nixpkgs.nixlore.dev>
In-Reply-To: <456702@nixpkgs.nixlore.dev>
References: <456702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456702#issuecomment-3464293607
X-GitHub-Login: schromp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some simplification might be possible but is upstream using gtk3 or gtk4? 
> (Seems like upstream is using gtk3 - https://github.com/deadlock-mod-manager/deadlock-mod-manager/blob/13ef4c52bd81f283a026f4762be084ac20e4d5e2/apps/desktop/Cargo.lock#L1878)
> 
> Also yours double-wraps as mentioned, and it's missing some bits like installing the icon + desktop file.

Are you sure? I used it regularly for a week and all my launchers picked it up like the files were there. Though i cant check because ill be away from my pc until sunday

The double wrap was necessary because i didnt get the program to pick up the dependency otherwise. I would be happy to know if there is another solution though
