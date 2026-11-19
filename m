From: "oskardotglobal" <oskardotglobal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/pelican-panel: enable plugin support
Date: Thu, 19 Nov 2026 09:32:26 +0000
Message-ID: <589604.c7005220387@nixpkgs.nixlore.dev>
In-Reply-To: <589604@nixpkgs.nixlore.dev>
References: <589604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589604#issuecomment-7005220387
X-GitHub-Login: oskardotglobal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two things: 
- Isn‘t having a `composer` and `.composer` dir confusing? Shouldn‘t that be something like `composer/{project,home}`
- I am not too familiar on how pelican handles this, but in case Pelican reuses its composer project for the panel, wouldn‘t this mean we would manually have to install some dependencies into it? Since plugins might expect something is already installed?
