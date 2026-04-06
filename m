From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sony-headphones-client: switch to maintained fork
Date: Mon, 06 Apr 2026 22:04:02 +0000
Message-ID: <507395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507395
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sony-headphones-client is currently built from [Plutoberth/SonyHeadphonesClient](https://github.com/Plutoberth/SonyHeadphonesClient) which has been archived since July 2025.
Meanwhile, [mos9527/SonyHeadphonesClient](https://github.com/mos9527/SonyHeadphonesClient) seems to be the most actively maintained fork which also implements support for XM5/XM6 series.

The only issue with the mos9527 fork is that at the moment it currently:
- does not offer any stable releases for the v2 branch, so would need to be pinned against master.
- the reworked master/v2 branch currently doesnt support older XM3/XM4 headphones properly, so the upgrade would cause regression for users of those

---
GitHub: https://github.com/NixOS/nixpkgs/issues/507395
