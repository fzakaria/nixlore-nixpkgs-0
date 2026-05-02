From: "kossLAN" <kossLAN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] treewide: almost-drop KF5
Date: Sat, 02 May 2026 19:08:50 +0000
Message-ID: <513691.c4364525362@nixpkgs.nixlore.dev>
In-Reply-To: <513691@nixpkgs.nixlore.dev>
References: <513691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513691#issuecomment-4364525362
X-GitHub-Login: kossLAN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qtengine uses KF5 for color scheme parsing and icon engine for Qt5 theming support, I'd rather wait for the full removal of KF5 personally. Though, if Darkly Qt5 is going away then the only option would be breeze, so not sure it matters too much. Additionally, people can just use the flake package until a further KF5 removal.
