From: "bramd" <bramd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BRLTTY: missing Polkit support prevents Orca from using BRLAPI
Date: Mon, 13 Jul 2026 18:11:35 +0000
Message-ID: <540757.c4961126483@nixpkgs.nixlore.dev>
In-Reply-To: <540757@nixpkgs.nixlore.dev>
References: <540757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540757#issuecomment-4961126483
X-GitHub-Login: bramd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pcressant Thanks, agreed that VM testing adds a layer of complexity. I've an old laptop I could use for this, will try to find some time in the coming days to do a test run.

Do you see this being useful on non-Linux platforms as well or should we conditionally add this one on Linux only?

I assume you used a real braille display for testing. For most users NixOs would not be the first distro they use, did you use BRLTTY on onther distro's as well and if so, are you missing other things in the package we should change/add?
