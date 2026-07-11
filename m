From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mkvtoolnix
Date: Sat, 11 Jul 2026 06:11:18 +0000
Message-ID: <540331.c4942954592@nixpkgs.nixlore.dev>
In-Reply-To: <540331@nixpkgs.nixlore.dev>
References: <540331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540331#issuecomment-4942954592
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, it seems it tries to build some GUI tests when the GUI is disabled.
I'm trying to see if there's an easy fix, otherwise I'll revert the update for now.
