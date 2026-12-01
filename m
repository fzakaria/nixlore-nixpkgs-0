From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: unbreak packages on darwin (1/8)
Date: Tue, 01 Dec 2026 10:32:47 +0000
Message-ID: <596021.rc4752720107@nixpkgs.nixlore.dev>
In-Reply-To: <596021.patch.4ba1bc4f6f4c@nixpkgs.nixlore.dev>
References: <596021@nixpkgs.nixlore.dev> <596021.patch.4ba1bc4f6f4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596021#discussion_r4752720107
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simpful/default.nix b/pkgs/development/python-modules/simpful/default.nix

```suggestion
  # the default macOS backend aborts in the sandbox
  env.MPLBACKEND = "Agg";

  pythonImportsCheck = [ "simpful" ];
```
