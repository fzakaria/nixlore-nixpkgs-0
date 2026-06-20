From: "phyrophone" <phyrophone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tux-manager: init at 1.0.8
Date: Sat, 20 Jun 2026 15:58:07 +0000
Message-ID: <510611.c4758877378@nixpkgs.nixlore.dev>
In-Reply-To: <510611@nixpkgs.nixlore.dev>
References: <510611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510611#issuecomment-4758877378
X-GitHub-Login: phyrophone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New changes
- updated from 1.0.4 to 1.0.7
- use the new official .desktop file instead of a custom one
- use doInstallCheck
- wrap with `LD_LIBRARY_PATH : /run/opengl-driver/lib`
- enable parallel building
