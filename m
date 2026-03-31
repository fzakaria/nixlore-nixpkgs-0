From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] lomiri-qt6: init
Date: Tue, 31 Mar 2026 15:27:02 +0000
Message-ID: <467662.c4163493381@nixpkgs.nixlore.dev>
In-Reply-To: <467662@nixpkgs.nixlore.dev>
References: <467662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467662#issuecomment-4163493381
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changes here *should* be fine AFAIK, and there's no one else maintaining the Lomiri DE, so I'm gonna go ahead with this for now.

Should get `libsForQt5.qtwebengine` closer to being dropped (I'll drop `lomiri.morph-browser` in a separate PR just so this one stops exploding in scope), and I will no longer need to either base all of the other Qt6 ports on this branch or throw them into it…
