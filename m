From: "electricbrass" <electricbrass@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] odamex: 0.9.5 -> 11.1.1; add eljamm to maintainers
Date: Sun, 09 Nov 2025 18:57:34 +0000
Message-ID: <459626.c3508682344@nixpkgs.nixlore.dev>
In-Reply-To: <459626@nixpkgs.nixlore.dev>
References: <459626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459626#issuecomment-3508682344
X-GitHub-Login: electricbrass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did some testing and I was unable to change the iwad directory through the interface, many buttons didn't do anything and return error 2 in terminal. I set up the iwad directory using the env variable but still got error 2. Looks like it is broken on darwin unfortunately.

The issue with some of the buttons in that gui being non-functional was an upstream bug that has since been fixed, the should be in the next release.



> I do get this crash on `odalaunch`, but it's probably something I'm doing in my config.

I don't know for sure on this crash, but Odalaunch can be unstable with newer versions of wxWidgets. The Flatpak includes an older wxWidgets 3.0.5 for this reason. Odalaunch is essentially unmaintained at this point unfortunately.
