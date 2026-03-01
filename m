From: "Superredstone" <Superredstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotiflac: init at 7.1.6
Date: Sun, 01 Mar 2026 11:27:09 +0000
Message-ID: <486412.c3979786082@nixpkgs.nixlore.dev>
In-Reply-To: <486412@nixpkgs.nixlore.dev>
References: <486412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486412#issuecomment-3979786082
X-GitHub-Login: Superredstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was now able to embed ffmpeg as a dependency, I hope that this is the correct way to do it and not an hack 
```
    wrapProgram $out/bin/spotiflac \
      --prefix PATH : ${lib.makeBinPath [ ffmpeg_7-headless ]}
```
