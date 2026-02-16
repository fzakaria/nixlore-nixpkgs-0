From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bombsquad: no icon
Date: Mon, 16 Feb 2026 04:32:04 +0000
Message-ID: <488709.c3906376091@nixpkgs.nixlore.dev>
In-Reply-To: <488709@nixpkgs.nixlore.dev>
References: <488709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488709#issuecomment-3906376091
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is 1024x1024 icon not being picked up a kde bug or expected behaviour?

Each icon theme has an index.theme file which enumerates all the directories libraries have to search icons in. For hicolor, index.theme is here: https://gitlab.freedesktop.org/xdg/default-icon-theme/-/blob/master/index.theme. I see 512x512@2 in there but not 1024x1024.
