From: "srounce" <srounce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gerbv: Add patch to fix build
Date: Sat, 24 Jan 2026 15:18:31 +0000
Message-ID: <482899.c3794802648@nixpkgs.nixlore.dev>
In-Reply-To: <482899@nixpkgs.nixlore.dev>
References: <482899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482899#issuecomment-3794802648
X-GitHub-Login: srounce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qweered Thanks for running it. The next step after merging this is then getting pcb2gcode working again, as right now it won't even attempt to build due to gerbv failing. 

Edit: Also thinking about it, has this version of pcb2gcode ever worked on darwin? The v2.5.0 release on the project GitHub page only has a published binary for x86_64-linux.
