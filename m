From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] odamex: 0.9.5 -> 11.1.1; add eljamm to maintainers
Date: Sat, 08 Nov 2025 09:11:43 +0000
Message-ID: <459626.c3506238190@nixpkgs.nixlore.dev>
In-Reply-To: <459626@nixpkgs.nixlore.dev>
References: <459626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459626#issuecomment-3506238190
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did some testing and I was unable to change the iwad directory through the interface, many buttons didn't do anything and return error 2 in terminal. I set up the iwad directory using the env variable but still got error 2.

Did you set the Odamex directory? You can either do it from the settings, or change `OdamexDirectory` in `~/.odalaunch` to point to `/run/current-system/sw/bin/` if you installed `Odamex` in your system, or `/absolute/path/to/build/result/bin`. You may have to restart the launcher after you do this, for the changes to take effect. Then, the orange button at the top-left should start the client and show you the WADs:

https://github.com/user-attachments/assets/f969fc68-d84f-4265-bb9c-ae7c4d6cecf8
