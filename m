From: "c3n21" <c3n21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] orca-ide: init at 1.4.173
Date: Sat, 03 Oct 2026 20:01:39 +0000
Message-ID: <549631.c5972963746@nixpkgs.nixlore.dev>
In-Reply-To: <549631@nixpkgs.nixlore.dev>
References: <549631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549631#issuecomment-5972963746
X-GitHub-Login: c3n21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package works but I get this error

```text
Remote terminals are unavailable: node-pty's native binding is not loadable on this host. If it is missing the C/C++ build tools needed to compile node-pty, install make, a C++ compiler, and python3 on the remote host, then reconnect. Otherwise reconnect to reinstall the relay's native modules, and check that the remote Node.js version and architecture match the installed binding.
If this persists, please [file an issue](https://github.com/stablyai/orca/issues).
```

in a remote host shell
