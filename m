From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: diffoscope: eval failure on aarch64-linux
Date: Fri, 21 Nov 2025 23:37:56 +0000
Message-ID: <463873.c3564997720@nixpkgs.nixlore.dev>
In-Reply-To: <463873@nixpkgs.nixlore.dev>
References: <463873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463873#issuecomment-3564997720
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Came up with #463877 as a workable fix, `lib.meta.availableOn` + `lib.filter` isn't behaving as expected which is very weird.
