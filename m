From: "haansn08" <haansn08@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qxmpp: 1.16.1 -> 1.16.3
Date: Thu, 30 Jul 2026 09:22:25 +0000
Message-ID: <547304.r4817288051@nixpkgs.nixlore.dev>
In-Reply-To: <547304@nixpkgs.nixlore.dev>
References: <547304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547304#pullrequestreview-4817288051
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Kaidan builds, but doesn't start up anymore with this update:
```
$ result/bin/kaidan
qt.multimedia.symbolsresolver: Couldn't load pipewire-0.3 library
qt.multimedia.symbolsresolver: Couldn't resolve pipewire-0.3 symbols
QQmlApplicationEngine failed to load component
qrc:/qml/main.qml:114:3: CallPage is not a type
qt.sql.qsqldatabase: QSqlDatabase requires a QCoreApplication
```
