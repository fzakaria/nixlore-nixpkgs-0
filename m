From: "youmu-ze-goast3" <youmu-ze-goast3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/rutorrent: Can't find .meta for magnets
Date: Sun, 21 Sep 2025 10:45:05 +0000
Message-ID: <444933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444933
X-GitHub-Login: youmu-ze-goast3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey when I add magnet such as
```
magnet:?xt=urn:btih:%D9%84%EF%BF%BDz%EF%BF%BD%EF%BF%BD{!L%D8%B6%04%EF%BF%BD%EF%BF%BDbL}%EF%BF%BD%EF%BF%BDz&tr=https%3A%2F%2Facademictorrents.com%2Fannounce.php&tr=udp%3A%2F%2Ftracker.coppersurfer.tk%3A6969&tr=udp%3A%2F%2Ftracker.opentrackr.org%3A1337%2Fannounce
```
I took from (https://academictorrents.com/details/d984f67af9917b214cd8b6048ab5624c7df6a07a) for showing it here. The meta never actually resolve

https://github.com/user-attachments/assets/722d45c5-8348-4f78-b7d4-778e682689ea

Adding .torrent directly or using another torrent software to convert magnet link to actual real .torrent and then importing it working too

I'm on x86 tested on release 25.05 commit `e0470c53ebd387cc61bbb817707681de234e1ac7` but also tried commit at the end from #216713

---
GitHub: https://github.com/NixOS/nixpkgs/issues/444933
