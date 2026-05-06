From: "gaving" <gaving@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [25.11] direnv: build failure on darwin due to test-fish failure
Date: Wed, 06 May 2026 15:33:00 +0000
Message-ID: <507531.c4389645226@nixpkgs.nixlore.dev>
In-Reply-To: <507531@nixpkgs.nixlore.dev>
References: <507531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507531#issuecomment-4389645226
X-GitHub-Login: gaving
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unsure what changed upstream but reverted my `direnv` overlay commit and removed my pinned `nixpkgs-darwin-fish` url and I'm building again on darwin without issue with a working fish. 🤷‍♂️ 

```
nh darwin switch -u -H 'mac' . --ask
```

```
❯ fish --version
fish, version 4.2.1
```
