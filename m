From: "protodeniz" <protodeniz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: brave should not hardcode its exec path in its *.desktop files
Date: Sun, 19 Jul 2026 12:52:02 +0000
Message-ID: <543506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543506
X-GitHub-Login: protodeniz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

trying to wrap the brave package for the purpose of sandboxing or the likes breaks its *.desktop files' handling of the executable because [it seems to hardcode the path](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/br/brave/make-brave.nix#L220-L221). just like glide or ungoogled chromium, or many other packages, it should just use something like `Exec=brave`

i can send a patch if maintainers willing to accept it. lastly, i did not consider this as a package bug, but feel free to tell me otherwise.

pinging maintainers: @uskudnik @jefflabonte @nasirhm @buckley310

---
GitHub: https://github.com/NixOS/nixpkgs/issues/543506
