From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.plasma-workspace: plasmashell crash on login
Date: Tue, 03 Mar 2026 17:45:59 +0000
Message-ID: <496163.c3992616722@nixpkgs.nixlore.dev>
In-Reply-To: <496163@nixpkgs.nixlore.dev>
References: <496163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496163#issuecomment-3992616722
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, its not the kernel Issue. I switchted to 6.12 and it still does not work.
Then I removed my dGPU from vfio at boot and now it works.

Can anyone explain, why this does not work anymore?
