From: "cseelhoff" <cseelhoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] partydeck: init at 0.8.6
Date: Sat, 30 May 2026 18:52:07 +0000
Message-ID: <522351.c4583886433@nixpkgs.nixlore.dev>
In-Reply-To: <522351@nixpkgs.nixlore.dev>
References: <522351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522351#issuecomment-4583886433
X-GitHub-Login: cseelhoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Left For Dead 2 worked just fine for me. I had to enable gamepad in the L4D2 settings, hosted a coop local server and it invite. It auto pulled in the 2nd player. Here is the handler. If you need the instructions I used for my build let me know. But I think you may have that already.

{
  "name": "Left 4 Dead 2",
  "author": "partydeck",
  "version": "1",
  "info": "",
  "spec_ver": 3,
  "path_gameroot": "",
  "runtime": "",
  "exec": "left4dead2.exe",
  "args": "-novid -game left4dead2 -w $WIDTH -h $HEIGHT -windowed -nojoy +sv_lan 1",
  "env": "",
  "sdl2_override": "No",
  "pause_between_starts": null,
  "use_goldberg": true,
  "steam_appid": 550,
  "game_null_paths": []
}
