From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] copilot-language-server: trim bundled platform artifacts
Date: Tue, 04 Aug 2026 10:53:53 +0000
Message-ID: <549036.c5178017144@nixpkgs.nixlore.dev>
In-Reply-To: <549036@nixpkgs.nixlore.dev>
References: <549036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549036#issuecomment-5178017144
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the work!

It would be cool if you added a `versionCheckHook` so we know that the binary also executes correctly and not only builds.

Adding this would be enough:
```nix
  doInstallCheck = true;
  nativeInstallCheckInputs = [
    versionCheckHook
  ];
```
