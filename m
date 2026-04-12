From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/containers: localAddress blocks gateway configuration (no internet in container)
Date: Sun, 12 Apr 2026 13:39:28 +0000
Message-ID: <509247.c4231618283@nixpkgs.nixlore.dev>
In-Reply-To: <509247@nixpkgs.nixlore.dev>
References: <509247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509247#issuecomment-4231618283
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/509254#issuecomment-4231589333 for bisection of the VM test failures to https://github.com/NixOS/nixpkgs/commit/b3054f010f9d31eaf040b8961a4780d183738222 ( https://github.com/NixOS/nixpkgs/pull/435781 ).

I'm not sure if this triggers the issues in this issue, but it's very similar looking.
