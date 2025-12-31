From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some packages may fail to compile with GCC 15
Date: Wed, 31 Dec 2025 12:10:05 +0000
Message-ID: <475479.c3702088799@nixpkgs.nixlore.dev>
In-Reply-To: <475479@nixpkgs.nixlore.dev>
References: <475479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475479#issuecomment-3702088799
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- From: #388196

Only a few packages are still affected, but they might also be failing GCC15. I think we might want to drop the one that no one bother fixing to this day:

- [x] cdesktopenv #481786
- [ ] gerbil
- [ ] gerbil-unstable #414581
- [ ] linuxPackages_zen.digimend
- [ ] linuxPackages_zen.rtl8188eus-aircrack (already marked as broken)
- [ ] python313Packages.cyclonedds-python
- [x] python313Packages.pysqlcipher3 #475218
- [x] radiance #451240
