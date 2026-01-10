From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ciscoPacketTracer9: init at 9.0.0
Date: Sat, 10 Jan 2026 21:08:40 +0000
Message-ID: <456650.c3733555655@nixpkgs.nixlore.dev>
In-Reply-To: <456650@nixpkgs.nixlore.dev>
References: <456650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456650#issuecomment-3733555655
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package seems to work well, I tested it on a KDE Plasma VM.
The desktop files have the icon, the main desktop file opens the app. For the first time login is required, by default it tries to open it in the system browser which does nothing for me, after going into Advanced Settings and checking "Use internal web browser for Cisco Networking Academy login", logging in works just like in version 8.
Tested a basic networking configuration with a router and PC, no issues. In a browser I opened a Packet Tracer Skills Assessment task in one of my courses, starting the assessment launched the PTSA desktop file, and loaded the simulation.
