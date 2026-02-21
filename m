From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libretranslate: fix stdout logging
Date: Sat, 21 Feb 2026 19:16:35 +0000
Message-ID: <485838.c3939276437@nixpkgs.nixlore.dev>
In-Reply-To: <485838@nixpkgs.nixlore.dev>
References: <485838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485838#issuecomment-3939276437
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested this change locally and it causes libretranslate's startup messages to be logged to the journal:

```
Feb 21 11:15:09 server libretranslate[31708]: Updating language models
Feb 21 11:15:09 server libretranslate[31708]: Found 98 models
Feb 21 11:15:10 server libretranslate[31708]: Loaded support for 49 languages (98 models total)!
Feb 21 11:15:10 server libretranslate[31708]: Running on http://127.0.0.1:5000
```
