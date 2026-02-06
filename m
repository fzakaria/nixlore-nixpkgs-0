From: "Nivalux" <Nivalux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linphone: UI scaling issue
Date: Fri, 06 Feb 2026 16:42:17 +0000
Message-ID: <487639.c3861432083@nixpkgs.nixlore.dev>
In-Reply-To: <487639@nixpkgs.nixlore.dev>
References: <487639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487639#issuecomment-3861432083
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which platform did you use for your screenshot @Naxdy ?

If I launch it with `QT_QPA_PLATFORM=xcb nix run github:NixOS/nixpkgs/pull/487626/head#linphone`, then it is scaled correctly.

What does it say in log, when starting it?
`2026-02-06 17:39:03:954 [app] MESSAGE [App]: Display server : xcb`

https://github.com/user-attachments/assets/09f530e0-6a3c-4b56-b77e-2f920fed6c27
