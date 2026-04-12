From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Enable systemd stage 1 by default
Date: Sun, 12 Apr 2026 13:23:29 +0000
Message-ID: <435781.c4231592686@nixpkgs.nixlore.dev>
In-Reply-To: <435781@nixpkgs.nixlore.dev>
References: <435781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435781#issuecomment-4231592686
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, a git bisect has identified b3054f010f9d31eaf040b8961a4780d183738222 as triggering failures in nixosTests.{openssh,nfs4,samba}: https://github.com/NixOS/nixpkgs/issues/509254#issuecomment-4231589333
