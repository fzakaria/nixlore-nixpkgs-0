From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyfa: update dependency
Date: Fri, 21 Nov 2025 13:11:28 +0000
Message-ID: <462542.c3562973014@nixpkgs.nixlore.dev>
In-Reply-To: <462542@nixpkgs.nixlore.dev>
References: <462542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462542#issuecomment-3562973014
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pyfa was no longer building, so I updated the wrapGAppsHook to the latest version

`wrapGAppsHook4` is not the newer version of `wrapGAppsHook3`, it is adding GTK4 to the wrapper instead of GTK3. wxGTK/wxpython is GTK3.
