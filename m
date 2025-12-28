From: "dietmarw" <dietmarw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vokoscreen-ng: 4.7.0 -> 4.8.1
Date: Sun, 28 Dec 2025 12:08:43 +0000
Message-ID: <474225.r3614655866@nixpkgs.nixlore.dev>
In-Reply-To: <474225@nixpkgs.nixlore.dev>
References: <474225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474225#pullrequestreview-3614655866
X-GitHub-Login: dietmarw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Compiled and tested binary. The only thing that it is complaining about is:

```
qt.multimedia.symbolsresolver: Couldn't load pipewire-0.3 library
qt.multimedia.symbolsresolver: Couldn't resolve pipewire-0.3 symbols
```
But that has also been the case for the current version 4.7.0

Reviewed-by: dietmarw <dietmarw@users.noreply.github.com>
