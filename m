From: "crertel" <crertel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmstudio: Fix signing on Darwin
Date: Fri, 17 Apr 2026 05:38:36 +0000
Message-ID: <507139.c4265708769@nixpkgs.nixlore.dev>
In-Reply-To: <507139@nixpkgs.nixlore.dev>
References: <507139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507139#issuecomment-4265708769
X-GitHub-Login: crertel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@deftdawg OSX being what it is, I don't think it'd hurt anything to use `/usr/bin/codesign`, right? It's probably not going to move anywhere.
