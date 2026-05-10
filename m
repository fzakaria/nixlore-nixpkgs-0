From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zapret2: init module
Date: Sun, 10 May 2026 05:51:22 +0000
Message-ID: <512297.c4414559023@nixpkgs.nixlore.dev>
In-Reply-To: <512297@nixpkgs.nixlore.dev>
References: <512297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512297#issuecomment-4414559023
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. I updated it to have documentation and a NixOS test. Also I added some more systemd hardening (in addition to the one done by upstream), in particular I made it run under a dynamic user and have a syscall filter. Please give it another look when you have time :)
