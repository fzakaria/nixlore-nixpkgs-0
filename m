From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-poral: remove broken NIX_XDG_DESKTOP_PORTAL_DIR patch
Date: Sun, 28 Jun 2026 23:09:12 +0000
Message-ID: <529088.c4827691410@nixpkgs.nixlore.dev>
In-Reply-To: <529088@nixpkgs.nixlore.dev>
References: <529088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529088#issuecomment-4827691410
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has anyone checked the flatpak-portal? It doesn't read NIX_XDG_DESKTOP_PORTAL_DIR currently yet it doesn't seem to read XDG_DATA_DIRS either since it's broken (#529030). Would be really nice if flatpak-portal was fixed too...
