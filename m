From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.e2b: 1.5.1 -> 2.35.0, python3Packages.e2b-code-interpreter: 1.5.1 -> 2.9.0
Date: Tue, 11 Aug 2026 13:00:02 +0000
Message-ID: <546306.rc3758150763@nixpkgs.nixlore.dev>
In-Reply-To: <546306.patch.a6fab829cda1@nixpkgs.nixlore.dev>
References: <546306@nixpkgs.nixlore.dev> <546306.patch.a6fab829cda1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546306#discussion_r3758150763
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/e2b-code-interpreter/default.nix b/pkgs/development/python-modules/e2b-code-interpreter/default.nix

```suggestion
  # Import e2b_code_interpreter from $out rather than the source tree.
  preCheck = ''
    rm -r e2b_code_interpreter
  '';
```
Nit avoid putting comments in nix strings (there's another occurence in this PR.
