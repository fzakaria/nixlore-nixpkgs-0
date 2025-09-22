From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm-chili-theme: module "QtQuick.Controls" failed to load
Date: Mon, 22 Sep 2025 01:40:42 +0000
Message-ID: <443812.c3316479534@nixpkgs.nixlore.dev>
In-Reply-To: <443812@nixpkgs.nixlore.dev>
References: <443812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443812#issuecomment-3316479534
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I made a general assumption that in this case turned out to be wrong. 

Looking at https://github.com/MarianArlt/sddm-chili?tab=readme-ov-file#chili-login-theme-for-sddm, it requires qt5 and specifically qtquickcontrols as well. I'll try to see if I can get it working.

But yeah, qt5 is still going away (the timeline is unspecified afaik) and you _may_ want to consider switching to another theme.
