From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make 'marked as insecure, refusing to evaluate' eval errors' cause more obvious
Date: Fri, 26 Sep 2025 20:07:00 +0000
Message-ID: <438881.c3340319860@nixpkgs.nixlore.dev>
In-Reply-To: <438881@nixpkgs.nixlore.dev>
References: <438881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438881#issuecomment-3340319860
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The approach I've taken so far is

```sh
nixos-rebuild build --show-trace 2>&1 | grep 'while evaluating derivation'
```
