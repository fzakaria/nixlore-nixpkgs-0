From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pigpio: fix build with modern GCC
Date: Sat, 16 May 2026 15:09:18 +0000
Message-ID: <520960.c4467222314@nixpkgs.nixlore.dev>
In-Reply-To: <520960@nixpkgs.nixlore.dev>
References: <520960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520960#issuecomment-4467222314
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar I hope that's the correct way to go about fixing this build for now.
Patching the individual signatures didn't seem like a fruitful endeavor; but perhaps
I will prepare an upstream PR if I run out of material this ZurichZHF.

If so, I'd still think it's not the best idea to drag the diff around as a patch instead of
just adding a simple build flag for now; or are there upsides to the patch file I'm missing?
