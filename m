From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fallout-ce, fallout2-ce: add darwin support
Date: Fri, 10 Oct 2025 05:05:57 +0000
Message-ID: <450547.c3388306149@nixpkgs.nixlore.dev>
In-Reply-To: <450547@nixpkgs.nixlore.dev>
References: <450547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450547#issuecomment-3388306149
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/user-attachments/assets/0285ae68-b52f-41fb-b2ac-a8037e956f6c

For those testing: if you want to change to windowed mode, edit the f{1,2}_res.ini:
```
[MAIN]
WINDOWED=1
GRAPHICS_MODE=2
SCALE_2X=1
COLOUR_BITS=32
SCR_WIDTH=1512
SCR_HEIGHT=800
```
