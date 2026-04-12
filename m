From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosTests.{openssh,nfs4,samba} failing: "Network is unreachable"
Date: Sun, 12 Apr 2026 13:31:05 +0000
Message-ID: <509254.c4231605003@nixpkgs.nixlore.dev>
In-Reply-To: <509254@nixpkgs.nixlore.dev>
References: <509254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509254#issuecomment-4231605003
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the minimal test fails on b3054f010f9d31eaf040b8961a4780d183738222 but passes with `boot.initrd.systemd.enable = false;` set on client and server.
