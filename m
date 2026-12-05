From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] azahar: 2126.2 -> 2127.1
Date: Sat, 05 Dec 2026 14:33:07 +0000
Message-ID: <594842.c7439663651@nixpkgs.nixlore.dev>
In-Reply-To: <594842@nixpkgs.nixlore.dev>
References: <594842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594842#issuecomment-7439663651
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It doesn't start after the update on `x86_64-linux`, I get `Segmentation fault` immediately

Seems to be related to https://github.com/azahar-emu/azahar/issues/2929, could you give more details of your setup? 

- Does it crash with no controller or USB adapter plugged in? 
- Does it crash with a fresh config, for example with XDG_CONFIG_HOME and XDG_DATA_HOME pointing to an empty folder? 
- Wayland or X11, and which GPU?

I am unable to reproduce it with a fresh install and no controller, I will do some more testing later when I can test with a controller.
