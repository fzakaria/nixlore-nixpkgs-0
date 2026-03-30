From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_26.05_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Mon, 30 Mar 2026 15:25:33 +0000
Message-ID: <504935.c4155908890@nixpkgs.nixlore.dev>
In-Reply-To: <504935@nixpkgs.nixlore.dev>
References: <504935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504935#issuecomment-4155908890
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm also looking at removing a big chunk of KF5 stuff, now that its biggest dependent (Krita) is switched to Qt6.

which is still considered beta https://github.com/KDE/krita/blob/c77025f8658e80a8b00142502e4f99c97d0426af/CMakeLists.txt#L389-L392 and they ask to not ship it, yet. https://github.com/KDE/krita/blob/c77025f8658e80a8b00142502e4f99c97d0426af/CMakeLists.txt#L367-L370

Lets see how that evolves and how stable it will be until Mai.
