From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodejs/npm: nodejs's util.h shadows util.h from the macOS sdk (breaks node-pty)
Date: Fri, 31 Oct 2025 15:15:07 +0000
Message-ID: <457238.c3473539456@nixpkgs.nixlore.dev>
In-Reply-To: <457238@nixpkgs.nixlore.dev>
References: <457238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457238#issuecomment-3473539456
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Regarding gemini-cli/qwen-code:
cc @taranarmo @kirillrdy @xiaoxiangmoe, @FlameFlag @lonerOrz 

I found this work-around that I apply in nix-ai-tools: https://github.com/numtide/nix-ai-tools/blob/5854a1c970364f0d8e7db55d8373cfad4fa3ba32/packages/darwinOpenptyHook/package.nix

i.e. gemini-cli fix: 
https://github.com/numtide/nix-ai-tools/commit/12f3f62922c495cccbc6c0c508a03d387052182d


I might do the fix for nixpkgs as well if I find the time, but feel free to take the lead.
