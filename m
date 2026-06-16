From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rbw: wrap with pinentry-curses for runtime PATH
Date: Tue, 16 Jun 2026 15:16:59 +0000
Message-ID: <525809.c4720360043@nixpkgs.nixlore.dev>
In-Reply-To: <525809@nixpkgs.nixlore.dev>
References: <525809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525809#issuecomment-4720360043
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently rbw picks pinentry from PATH, and this would suddenly make it so it  uses curses instead. Not great, if you picked a pinentry package in home-manager for example.
