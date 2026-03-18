From: "TheRedstoneDEV-DE" <TheRedstoneDEV-DE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drumkv1: 1.3.2 -> 1.4.1
Date: Wed, 18 Mar 2026 10:08:26 +0000
Message-ID: <497547.c4081265677@nixpkgs.nixlore.dev>
In-Reply-To: <497547@nixpkgs.nixlore.dev>
References: <497547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497547#issuecomment-4081265677
X-GitHub-Login: TheRedstoneDEV-DE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Took a deeper look into it and found that I just built it the wrong way around (tried another way of building the PR directly, without manual download).
Now I tested everything and it seems to work completely fine.
What I tested:
- standalone plugin UI (drumkv1_jack)
- loading the plugin in a DAW (Reaper, `QT_QPA_PLATFORM=xcb`)
