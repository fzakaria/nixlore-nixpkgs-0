From: "lvitaly" <lvitaly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-copilot-cli: 1.0.4 update broke the app entirely
Date: Sun, 15 Mar 2026 23:27:17 +0000
Message-ID: <500198.c4064163275@nixpkgs.nixlore.dev>
In-Reply-To: <500198@nixpkgs.nixlore.dev>
References: <500198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500198#issuecomment-4064163275
X-GitHub-Login: lvitaly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround
```nix
    (github-copilot-cli.overrideAttrs (oldAttrs: {
      postInstall = ''
      '';
    }))
```
