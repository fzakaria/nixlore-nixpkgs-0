From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: avoid crashing when fds are closed by using `log::`
Date: Wed, 25 Mar 2026 09:31:22 +0000
Message-ID: <503032.c4125050625@nixpkgs.nixlore.dev>
In-Reply-To: <503032@nixpkgs.nixlore.dev>
References: <503032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503032#issuecomment-4125050625
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have now tested this change, in my environments it seems to have the intended effect and produce reasonably well-formatted output. Still keeping as draft because the code changes need another quality pass, but looking promising AFAICS

@ElvishJerricco if you want to do an early review I can take into account any feedback

@r-vdp and @ncfavier: if you have the chance, I'd much appreciate it if you could take this PR for a spin, since you observed issues with the previous approach that I didn't hit on my environments.
