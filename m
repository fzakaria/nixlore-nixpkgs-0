From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.argostranslate: modernize, update, and enable tests
Date: Thu, 19 Feb 2026 20:40:50 +0000
Message-ID: <491472.c3929853178@nixpkgs.nixlore.dev>
In-Reply-To: <491472@nixpkgs.nixlore.dev>
References: <491472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491472#issuecomment-3929853178
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of the packages is trying to install spacy on import, I'm just having some trouble figuring out where it's happening. I'm currently working through the output of:

```
strace -f python  -v -m argostranslate.translate
```

But there's a lot.
