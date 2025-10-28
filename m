From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gruvbox-gtk-theme: drop gnome-themes-extra dependency
Date: Tue, 28 Oct 2025 01:39:15 +0000
Message-ID: <452559.c3454081843@nixpkgs.nixlore.dev>
In-Reply-To: <452559@nixpkgs.nixlore.dev>
References: <452559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452559#issuecomment-3454081843
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I analyzed more the topic. I think the dependency is still needed. It provides Adwaita that is used by the theme (just look also on `--libadwaita` argument).
