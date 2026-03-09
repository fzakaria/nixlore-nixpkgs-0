From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dvdplusrwtools: growisofs not working (missing mkisofs)
Date: Mon, 09 Mar 2026 15:07:08 +0000
Message-ID: <496529.c4024442620@nixpkgs.nixlore.dev>
In-Reply-To: <496529@nixpkgs.nixlore.dev>
References: <496529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496529#issuecomment-4024442620
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't remember maintaining `dvdplusrwtools`, but it seems that replacing `getenv ("MKISOFS");` with the path to `mkisofs` in `growisofs.c` should suffice to fix this.
