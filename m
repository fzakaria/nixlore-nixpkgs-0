From: "mishushakov" <mishushakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.e2b: 1.5.1 -> 2.35.0, python3Packages.e2b-code-interpreter: 1.5.1 -> 2.9.0
Date: Mon, 17 Aug 2026 14:10:25 +0000
Message-ID: <546306.rc3796901416@nixpkgs.nixlore.dev>
In-Reply-To: <546306.rc3758160613@nixpkgs.nixlore.dev>
References: <546306@nixpkgs.nixlore.dev> <546306.rc3758160613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546306#discussion_r3796901416
X-GitHub-Login: mishushakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/e2b-code-interpreter/default.nix b/pkgs/development/python-modules/e2b-code-interpreter/default.nix

Split out — the stack is now 9 commits, with the two maintainer additions as their own:

```
maintainers: add mishushakov
python3Packages.pyqwest: init at 0.9.0
python3Packages.protobuf-py-ext: init at 0.1.1
python3Packages.protobuf-py: init at 0.1.1
python3Packages.connectrpc: init at 0.11.1
python3Packages.e2b: 1.5.1 -> 2.39.1
python3Packages.e2b: add mishushakov to maintainers
python3Packages.e2b-code-interpreter: 1.5.1 -> 2.9.1
python3Packages.e2b-code-interpreter: add mishushakov to maintainers
```

The bump commits no longer touch `meta.maintainers`. I left `maintainers` inside the four `init` commits rather than splitting those as well, since a new package has to land with a maintainer — say the word if you'd rather those were separate too.
