From: "r4v3n6101" <r4v3n6101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gzdoom: some sounds are silent with BrutalDoom
Date: Sun, 10 Aug 2025 14:19:47 +0000
Message-ID: <431792.c3172667378@nixpkgs.nixlore.dev>
In-Reply-To: <431792@nixpkgs.nixlore.dev>
References: <431792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431792#issuecomment-3172667378
X-GitHub-Login: r4v3n6101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I've found some errors in the Debug build:
`You are using an unsupported OpenAL implementation` – during initialization. And...

```
>>>> Received AL error Received AL Invalid Operation (0xa004), oalsound. cpp: 226
>>>> Received AL error Received AL Invalid Operation (0xa004), oalsound. cpp: 1006
>>>> Received AL error Received AL Invalid Operation (0xa004), oalsound. cpp: 1006
>>>> Received AL error Received AL Invalid Operation (0xa004), oalsound. cpp: 1006
>>>> Received AL error Received AL Invalid Operation (0xa004), oalsound. cpp: 1006
```
...while trying to play certain sound
