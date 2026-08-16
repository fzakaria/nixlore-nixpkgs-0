From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cubyz: init at 0.4.2
Date: Sun, 16 Aug 2026 09:11:02 +0000
Message-ID: <455683.c5306686459@nixpkgs.nixlore.dev>
In-Reply-To: <455683@nixpkgs.nixlore.dev>
References: <455683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455683#issuecomment-5306686459
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built the game on x86_64-linux and it seems to work but music fails to load:
```
[error]: Couldn't find music with id "cubyz:totaldemented/cubyz_remastered". Searched path "assets/cubyz/music/totaldemented/cubyz_remastered.ogg" and "/home/marcin/.cubyz/serverAssets/cubyz/music/totaldemented/cubyz_remastered.ogg"
```
Looks like we need to add assets path to the searched paths.

I also get the same vulkan error about device layers as above but that's most likely an upstream issue, it's worth reporting if you can reproduce it.
