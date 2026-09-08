From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] woof-doom: 15.3.0 -> 16.0.0, modernize
Date: Tue, 08 Sep 2026 14:35:25 +0000
Message-ID: <561240.r5143098396@nixpkgs.nixlore.dev>
In-Reply-To: <561240@nixpkgs.nixlore.dev>
References: <561240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561240#pullrequestreview-5143098396
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good.

I just wonder why `flac` is not being found by `pkg-config`. I'm not sure if it's even used, so it may be safely ignored.
```
woof-doom> --   Found sndfile, version 1.2.2
woof-doom> Package flac was not found in the pkg-config search path.
woof-doom> Perhaps you should add the directory containing `flac.pc'
woof-doom> to the PKG_CONFIG_PATH environment variable
woof-doom> Package 'flac', required by 'sndfile', not found
woof-doom> Package flac was not found in the pkg-config search path.
woof-doom> Perhaps you should add the directory containing `flac.pc'
woof-doom> to the PKG_CONFIG_PATH environment variable
woof-doom> Package 'flac', required by 'sndfile', not found
woof-doom> Package flac was not found in the pkg-config search path.
woof-doom> Perhaps you should add the directory containing `flac.pc'
woof-doom> to the PKG_CONFIG_PATH environment variable
woof-doom> Package 'flac', required by 'sndfile', not found
woof-doom> Package flac was not found in the pkg-config search path.
woof-doom> Perhaps you should add the directory containing `flac.pc'
woof-doom> to the PKG_CONFIG_PATH environment variable
woof-doom> Package 'flac', required by 'sndfile', not found
```
