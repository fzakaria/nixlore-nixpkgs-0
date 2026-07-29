From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zed-editor,mistral-vibe: when clicking "Register your API Key": SyntaxError: invalid syntax
Date: Wed, 29 Jul 2026 12:15:48 +0000
Message-ID: <509706.c5117605805@nixpkgs.nixlore.dev>
In-Reply-To: <509706@nixpkgs.nixlore.dev>
References: <509706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509706#issuecomment-5117605805
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem persists with NixOS 26.05 with unset `MISTRAL_API_KEY`:
```
  File "/nix/store/zps7y8ram71kl31nf8w6sjxr8ix9618c-mistral-vibe-2.10.1/bin/vibe-acp", line 2
    PATH=${PATH:+':'$PATH':'}
         ^
SyntaxError: invalid syntax
```
Using:
```
❯ vibe-acp --version
vibe-acp 2.10.1

❯ vibe --version
vibe 2.10.1
```
