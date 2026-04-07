From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapQtAppsHook: dont inherit NIXPKGS_QT6_QML_IMPORT_PATH
Date: Tue, 07 Apr 2026 22:41:09 +0000
Message-ID: <507734.c4202635552@nixpkgs.nixlore.dev>
In-Reply-To: <507734@nixpkgs.nixlore.dev>
References: <507734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507734#issuecomment-4202635552
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What would be the right fix, if any?

Make whoever is loading the qml libraries ignore incompatible ones instead of crashing. Qt itself is already doing this for qt plugins.
