From: "brightmeows" <brightmeows@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jportaudio: init at 0-unstable-2025-10-24
Date: Fri, 24 Oct 2025 08:00:17 +0000
Message-ID: <439674.c3441662705@nixpkgs.nixlore.dev>
In-Reply-To: <439674@nixpkgs.nixlore.dev>
References: <439674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439674#issuecomment-3441662705
X-GitHub-Login: brightmeows
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it necessary to build the .jar file as well? I have checked a few repositories (most notably lr2oraja and beatoraja, along with smaller repos) on GitHub and they all seem to bundle their own `jportaudio.jar` file. I have opened #439674 which packages jportaudio as well before I found this PR and it works well with lr2oraja-endlessdream

Before I come to NixOS, I've tried on Arch Linux. In my memory, the portaudio isn't activated before importing the jar file.
