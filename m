From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: start vconsole-setup service after local-fs.target
Date: Thu, 07 Aug 2025 06:30:12 +0000
Message-ID: <430883.c3162683093@nixpkgs.nixlore.dev>
In-Reply-To: <430883@nixpkgs.nixlore.dev>
References: <430883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430883#issuecomment-3162683093
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried removing my entire [font config](https://github.com/JohnRTitor/nix-conf/blob/e02b7b77d6b14caa7725c1d5e6a2042c1295f2d9/system/fonts.nix) to see if it was affecting it. No luck, still happens.

Removing pieces from configurations isn't really the best way to test this. Any lead on this would be helpful.
