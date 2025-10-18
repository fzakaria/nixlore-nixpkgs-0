From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mrtg: gcc14 broke detection of print format specifiers
Date: Sat, 18 Oct 2025 11:02:55 +0000
Message-ID: <453032.r3353246765@nixpkgs.nixlore.dev>
In-Reply-To: <453032@nixpkgs.nixlore.dev>
References: <453032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453032#pullrequestreview-3353246765
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Mrtg will most likely not work properly when the environment variable LANG is set to UTF-8.
```
Maybe we could `WrapProgram $out/bin/mrtg`?
