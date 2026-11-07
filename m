From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave, brave-origin: drop
Date: Sat, 07 Nov 2026 15:20:05 +0000
Message-ID: <582838.c6708895787@nixpkgs.nixlore.dev>
In-Reply-To: <582838@nixpkgs.nixlore.dev>
References: <582838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582838#issuecomment-6708895787
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not use this package nor do I know if something happened to it recently which was not mentioned in the PR descritpion. However there are some conventions for how pull requests are handled. @adamcstephens 

Enough time must be given to the maintainers to review the change[1] unless it is a critical security fix, in this case there was no critical need to remove the package as the package had just been [updated](https://github.com/NixOS/nixpkgs/pull/581613) to the newest version at the time [1.98.63](https://brave.com/latest/), note it was merged in just 6 hours and so was the previous one.

1. [Since there is no policy for removals in pkgs/README.md for this](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#deprecatingremoving-packages), we should apply the implied meaning of this ["Ensure that the package maintainers are notified."](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-updates) and ["9. Create a pull request against Nixpkgs. Mention the package maintainer."](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#deprecatingremoving-packages)  for which 1 hour is not enough time, the usual procedure for non-security critical changes is to wait for about 7 days.

EDIT: also ["Before removing a package, one should try to find a new maintainer or fix smaller issues first."](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#deprecatingremoving-packages)
