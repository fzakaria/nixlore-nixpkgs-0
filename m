From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] supercollider: 3.13.1 -> 3.14.1
Date: Mon, 08 Jun 2026 10:19:58 +0000
Message-ID: <527684.c4647878137@nixpkgs.nixlore.dev>
In-Reply-To: <527684@nixpkgs.nixlore.dev>
References: <527684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527684#issuecomment-4647878137
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

passed nixpkgs-review for me. I've had this on startup

```
compile done
localhost : setting clientID to 0.
internal : setting clientID to 0.
Class tree inited in 0.03 seconds
ERROR: Class not defined.
  in interpreted text
  line 18 char 25:

          ~dirt = SuperDirt(2, s); // two output channels, increase if you want to pan across more channels
                           
          ~dirt.loadSoundFiles;   // load samples (path containing a wildcard can be passed in)
-----------------------------------
```

I've done a `rm -rf /home/teto/.local/share/SuperCollider/Extensions` previous to that command. I also dont have any sound.
I am not knowledgeable enough to know if it's due to cached files on my machine ? I've had all sorts of issues using that software though I was able to make it work in the end. I just booted it for this PR. If it works on your machine I am ok with merging
