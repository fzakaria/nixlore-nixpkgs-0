From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mill: fails to launch
Date: Tue, 21 Jul 2026 16:10:55 +0000
Message-ID: <544267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544267
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mill downloads a large number of files and then fails with
```
Server died during startup: ServerDied(OsProcess(92404),ServerLaunchOutputs{No daemon stdout

Daemon stderr:

Could not start dynamically linked executable: /home/anselmschueler/.cache/coursier/arc/https/cdn.azul.com/zulu/bin/zulu21.46.19-ca-jdk21.0.9-linux_x64.tar.gz/zulu21.46.19-ca-jdk21.0.9-linux_x64/bin/java
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld


})
```

Ping maintainers: @ZenithalHourlyRate

---
GitHub: https://github.com/NixOS/nixpkgs/issues/544267
