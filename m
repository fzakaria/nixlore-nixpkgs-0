From: "MagicTINTIN" <MagicTINTIN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraria-server: 1.4.5.8 -> 1.4.6.1
Date: Mon, 30 Nov 2026 23:26:27 +0000
Message-ID: <594806.c7295119320@nixpkgs.nixlore.dev>
In-Reply-To: <594806@nixpkgs.nixlore.dev>
References: <594806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594806#issuecomment-7295119320
X-GitHub-Login: MagicTINTIN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for my late reply @TomaSajt, I tried your .nix, it seems to work but it didn't fully work on my server but it might not be due to the NixOs conf this time.
Thank you for your time and your fix :)

Have a nice day

---
If it does interest you or you have any idea, thanks to your fix I now have this error
```
mono_w32socket_convert_error: no translation into winsock error for (126) "Required key not available"
```
After a quick lookup, I found a gh issue mentionning an issue with wireguard, which I am using to access my server.

So I tried it on my arch laptop, had the same error with wireguard enabled and it worked when I disabled it. So I guess your fix is working (as now I get the same error as on my server).
I'll try to figure out if it is my wg conf which is faulty, but it would weird because the previous server version is still working (so I created a forum thread https://forums.terraria.org/index.php?threads/cant-load-world-on-server-mono_w32socket_convert_error.152804/).
Don't put time in it if you don't have clue, thanks again for your help <3
