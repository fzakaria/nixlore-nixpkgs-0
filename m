From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] joycond: unstable-2021-07-30 -> 0-unstable-2026-03-02
Date: Fri, 27 Feb 2026 17:03:35 +0000
Message-ID: <485170.r3868024401@nixpkgs.nixlore.dev>
In-Reply-To: <485170@nixpkgs.nixlore.dev>
References: <485170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485170#pullrequestreview-3868024401
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You have not updated the `version` attribute. Could you also prefix it with `0-` to match [the current conventions](https://github.com/NixOS/nixpkgs/blob/db89791206f32d0e0c7618fa1d1475218cc8ea05/pkgs/README.md#versioning)?

Optionally you could also add update script so that future updates are handled automatically. Simply add this line to the package:

```nix
  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
```
