From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Sat, 15 Nov 2025 19:45:42 +0000
Message-ID: <461881.c3536817137@nixpkgs.nixlore.dev>
In-Reply-To: <461881@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#issuecomment-3536817137
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think I have a solution, I'll try to see if I can implement this with symlinkJoin

It's a big pain in the ass i can't think of anything that works. Setting jdks on PATH causes collision.

Basically I'm trying to do it so you don't have to constantly change the Java runtime location after each mass rebuild and GC run. Waste of 4 hours trying to get something while avoiding FHSEnv. Anyone with suggestions regarding this is welcome
