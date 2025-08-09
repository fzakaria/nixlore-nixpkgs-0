From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] calamares: 3.3.13 -> 3.4.0, qt6-ize, clean up
Date: Sat, 09 Aug 2025 20:12:56 +0000
Message-ID: <430636.c3172071639@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636#issuecomment-3172071639
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > 0003 is weird, do other distributions just not have links in the installer? Maybe we should just remove the links then?
> 
> Tested EndeavourOS, Neon, and Manjaro. All have the same issues and just remove the links 💀

Hmm, I wonder if we can cheese it with `XDG_OPEN_USE_PORTAL`...
