From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] gtk-engine-murrine: drop with all themes
Date: Sun, 02 Aug 2026 22:17:52 +0000
Message-ID: <544598.c5160604835@nixpkgs.nixlore.dev>
In-Reply-To: <544598@nixpkgs.nixlore.dev>
References: <544598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544598#issuecomment-5160604835
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi folks, this PR removes quite a lot of good themes most of which also support gtk3 and some even gtk4. For instance, I use `adapta-gtk-theme`, I don't have any gtk2 app on my system but the theme served just fine for gtk3 apps and `adapta-kde-theme` continues to serve for Qt apps. It seems `gtk-engine-murrine` isn't even used to build themes, it's just in `propagatedUserEnvPkgs` and it could have been just removed from there in all themes instead of removing themes thmeselves.
