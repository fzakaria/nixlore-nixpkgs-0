From: "TheZexquex" <TheZexquex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains.idea: dialogs do not display properly
Date: Tue, 23 Jun 2026 12:54:56 +0000
Message-ID: <531200.c4779404420@nixpkgs.nixlore.dev>
In-Reply-To: <531200@nixpkgs.nixlore.dev>
References: <531200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/531200#issuecomment-4779404420
X-GitHub-Login: TheZexquex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had the same problem with popups sticking to the right of the screen after updating. From my testing this seems to be an issue in jetbrains.jdk. The current version in unstable is 25.0.2, manually overriding with 25.0.3 works for me. 
My current workaround: 
https://github.com/TheZexquex/NixConfig/commit/d772708c16deb70ed23e782047f00081d8244810
(I'm sure there is a better way, since I don't know wtf I'm doing, but hey, at least it works for now)
