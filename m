From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: brave: video decoding problems
Date: Tue, 03 Feb 2026 05:09:42 +0000
Message-ID: <484821.c3839091833@nixpkgs.nixlore.dev>
In-Reply-To: <484821@nixpkgs.nixlore.dev>
References: <484821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484821#issuecomment-3839091833
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To make sure we're on the same page: 

- Other video (e.g., youtube) displays fine, correct?
- Are you  seeing a _glitchy_ green square or a solid and steady green square?

Next steps:

1. Check if there's anything funky in brave://gpu/ (e.g., anything that indicates that somethign has been "force enabled").
2. Try disabling hardware accellerated video decoding (brave://flags/#disable-accelerated-video-decode) and see if it works.
3. Try another chromium based browser and see if you can reproduce it there.
4. Ideally, try another WM (e.g., sway) and see if you can reproduce it there.
