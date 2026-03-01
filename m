From: "eiis1000" <eiis1000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obsidian: 1.11.5 -> 1.12.4
Date: Sun, 01 Mar 2026 04:41:39 +0000
Message-ID: <487401.c3979088654@nixpkgs.nixlore.dev>
In-Reply-To: <487401@nixpkgs.nixlore.dev>
References: <487401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487401#issuecomment-3979088654
X-GitHub-Login: eiis1000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i believe we should address #489339 before merging this since this update introduces the cli interface. i'll see whether i can find the time to work on this but i'm currently very busy for personal reasons so it might take a while

@w-lfchen I'm not sure I follow, what's the reason to not merge this in now? Currently (1.11) there is no CLI, and updating to 1.12 would mean that the desktop app gets the update while the CLI goes from nonexistent to not functional (which isn't a regression), so it seems to me that there's no reason to not merge the update now and then fix the CLI independently.
