From: "AntonFriberg" <AntonFriberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] github-copilot-app: 1.1.32 -> 1.6.2
Date: Thu, 26 Nov 2026 09:24:31 +0000
Message-ID: <592113.c7187938401@nixpkgs.nixlore.dev>
In-Reply-To: <592113@nixpkgs.nixlore.dev>
References: <592113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592113#issuecomment-7187938401
X-GitHub-Login: AntonFriberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked out PR revision `618bd148059e` (1.5.0) and built on `x86_64-linux` and opened its main window in a clean session. The startup logs did not show `Failed to list plugins`.  I also tested it in my own home-manager setup and it seems to work as expected even when signed in. I did not how to test plugin functionality since I cannot find mentions of plugin in the settings. Themes, experiments, model providers seem to work as expected. 

@tebriel could you try again on 1.5.0? It has been a while since nixpkgs updated this application and the changes are really good and needed.
