From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amnezia-vpn: 4.8.11.4 -> 4.8.14.1
Date: Wed, 18 Feb 2026 13:05:13 +0000
Message-ID: <488067.c3920731224@nixpkgs.nixlore.dev>
In-Reply-To: <488067@nixpkgs.nixlore.dev>
References: <488067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488067#issuecomment-3920731224
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't get this to work because of the error:
```
qrc:/ui/qml/Pages2/PageStart.qml:249:5: QML StackViewType: push: qrc:/ui/qml/Pages2/PageHome.qml:504 ApiPremV1MigrationDrawer is not a type
```
It requires ApiPremV1MigrationDrawer on the line 504 of the ui/qml/Pages2/PageHome.qml file, but [this](https://github.com/amnezia-vpn/amnezia-client/blob/4.8.12.9/client/ui/qml/Pages2/PageHome.qml) file is only 479 lines long!
This problem is driving me crazy, any help is appreciated.
https://github.com/user-attachments/assets/90782758-924f-4d42-b12d-cd75608dbbc4
