From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uutils-{tar,login,hostname}: init
Date: Fri, 16 Jan 2026 12:51:57 +0000
Message-ID: <478872.r3670735981@nixpkgs.nixlore.dev>
In-Reply-To: <478872@nixpkgs.nixlore.dev>
References: <478872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478872#pullrequestreview-3670735981
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you add `meta.mainProgram` (where applicable) please?
Also, consider adding
```nix
nativeInstallCheckInputs = [
  versionCheckHook
];
doInstallCheck = true;
```
where applicable.
