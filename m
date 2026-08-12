From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_radio-active_2.9.1_=E2=86=92_4.0.2?=
Date: Wed, 12 Aug 2026 08:24:22 +0000
Message-ID: <551764.c5264241795@nixpkgs.nixlore.dev>
In-Reply-To: <551764@nixpkgs.nixlore.dev>
References: <551764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551764#issuecomment-5264241795
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The maintainer knows that the package is outdated, but it will be difficult to update it as 
- one of it's dependencies is marked broken
- the src currently points to the maintainer fork as the package isn't for the moment XDG compliant. 

see https://github.com/nix-community/home-manager/pull/9725#issuecomment-5110649305


EDIT : 
@S0AndS0 even though the maintainer didn't merge your PR https://github.com/dpnkrpl/radio-active/pull/124,  he released a version with your fixes https://github.com/dpnkrpl/radio-active/pull/129. So that's one issue less though I don't understand why the upstream maintainer works like that
