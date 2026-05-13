From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpantom-lsp: init at 0.7.0
Date: Wed, 13 May 2026 20:49:03 +0000
Message-ID: <504192.r4285245459@nixpkgs.nixlore.dev>
In-Reply-To: <504192@nixpkgs.nixlore.dev>
References: <504192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504192#pullrequestreview-4285245459
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, two more nitpicks 😅 I hope these to be the last ones 🤞 

Could you add https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook ?

i.e.,
```nix
nativeInstallCheckInputs = [ versionCheckHook ];
doInstallCheck = true;
```
