From: "Superredstone" <Superredstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotiflac: init at 7.1.6
Date: Sat, 28 Feb 2026 10:04:14 +0000
Message-ID: <486412.c3976778443@nixpkgs.nixlore.dev>
In-Reply-To: <486412@nixpkgs.nixlore.dev>
References: <486412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486412#issuecomment-3976778443
X-GitHub-Login: Superredstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still get the following error when building with `buildGo126Module`, I'm guessing that there are issues with how wails build works.

```
>   ERROR   err: exit status 1: stderr: go: go.mod requires go >= 1.26 (running go 1.25.7; GOTOOLCHAIN=local)
```
