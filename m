From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixosTests.{openssh,nfs4,samba} failing: "Network is unreachable"
Date: Sun, 12 Apr 2026 12:43:00 +0000
Message-ID: <509254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509254
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs commit: f5c6b4fe94d6922e077bbab8f7945843e648e81c (master)

The following tests are failing with issues relating to "Network is unreachable" (i.e. routing issues in VM setup?):
* `nixosTests.openssh`
* `nixosTests.samba`
* `nixosTests.nfs4`

(More detail coming.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/509254
