From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jellyfin-media-player: 1.12.0 -> ???
Date: Thu, 27 Nov 2025 18:26:37 +0000
Message-ID: <465340.c3586989608@nixpkgs.nixlore.dev>
In-Reply-To: <465340@nixpkgs.nixlore.dev>
References: <465340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465340#issuecomment-3586989608
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added darwin to the supported platforms of `mpvqt` and added @reckenrode patch. Again, operating blind, I don't have a darwin system to test on.

I assume we'd need the debug symbols and some sort of darwin debugger to get some sort of stacktrace to understand what's throwing the exception?
