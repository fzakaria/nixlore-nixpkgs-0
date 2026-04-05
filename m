From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: 2025.3 -> 2026.1.1
Date: Sun, 05 Apr 2026 23:05:04 +0000
Message-ID: <506422.c4189680041@nixpkgs.nixlore.dev>
In-Reply-To: <506422@nixpkgs.nixlore.dev>
References: <506422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506422#issuecomment-4189680041
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can always* pull in software from unstable even if you are on a stable branch. I don't know how to do this without using Flakes, but if you are using Flakes for your system configuration, you can just add a second input for nixos-unstable and pull in the IDEs from there.

That's what I'm doing myself.

\* except if there are modules involved and the new versions are incompatible with the modules from stable, but that's not the case here.
