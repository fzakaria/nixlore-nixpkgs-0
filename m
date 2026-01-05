From: "Rexcrazy804" <Rexcrazy804@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nitrolaunch: init at 0.28.0
Date: Mon, 05 Jan 2026 17:45:28 +0000
Message-ID: <476478.c3711449552@nixpkgs.nixlore.dev>
In-Reply-To: <476478@nixpkgs.nixlore.dev>
References: <476478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476478#issuecomment-3711449552
X-GitHub-Login: Rexcrazy804
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Cargo.lock file is in the source but its not in the gui/src-tauri directory where the tauri hook can read

try using a `postPatch`
```nix
postPatch = ''
    cp Cargo.lock DESTINATION/Cargo.lock
''
```
