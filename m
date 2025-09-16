From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot: 4.4.1-stable -> 4.5-stable
Date: Tue, 16 Sep 2025 19:03:17 +0000
Message-ID: <443435.c3299989316@nixpkgs.nixlore.dev>
In-Reply-To: <443435@nixpkgs.nixlore.dev>
References: <443435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443435#issuecomment-3299989316
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@niklaskorz would you mind confirming the problem with the update script?  You can copy over 4.4/default.nix, run

```
pkgs/development/tools/godot/update.sh "4.5" "pkgs/development/tools/godot/4.5/default.nix"
```

And make sure the result is the same as before?  If you also have the same problem, I think it would be a good idea to put the fix from above in here (https://github.com/NixOS/nixpkgs/pull/443435#issuecomment-3299467624).
