From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clion,rider: can no longer be updated due to dependencies on unmaintained components
Date: Thu, 19 Nov 2026 12:59:14 +0000
Message-ID: <590447.c7009816866@nixpkgs.nixlore.dev>
In-Reply-To: <590447@nixpkgs.nixlore.dev>
References: <590447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590447#issuecomment-7009816866
X-GitHub-Login: TheArcaneBrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned, I'm willing to help if possible, though I'm unfamiliar with how jetbrains tools are built.
Option 1 sounds feasible, for as long as they're explicitly as marked as insecure?

Keep in mind that as mentioned, the discussions are coming from ReSharper, which I'm *fairly* certain is what provides most of Rider's main functionality? (inspections, formatting, ...), so I'm not sure if option 3 is feasible at all. I would figure CLion is in the same predicament, as it covers all 3 of C/C++/C#.
Option 4 may be difficult, if at all possible, unless the .so file in question is... both a .NET binary and unobfuscated.

If possible, I'd like to avoid 5 due to the current nixpkgs version being entirely dysfunctional with newer .NET versions (particularly, SDK version 11). I'm personally not using the Toolbox variants as those run in an FHSEnv, which disallows privilege escalation, and hence is quite annoying if working on system-level daemons.
