From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.autodocsumm
Date: Mon, 02 Mar 2026 10:26:04 +0000
Message-ID: <493540.c3983478899@nixpkgs.nixlore.dev>
In-Reply-To: <493540@nixpkgs.nixlore.dev>
References: <493540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493540#issuecomment-3983478899
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, I had to add "dist" to the outputs, otherwise, I get

```
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Executing pythonOutputDistPhase
mv: cannot move 'dist' to '': Device or resource busy
```
errors.
