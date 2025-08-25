From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxKernel.packages.linux_6_12.system76-io: missing system76-thelio-io.ko module
Date: Mon, 25 Aug 2025 21:25:29 +0000
Message-ID: <436053.c3221795726@nixpkgs.nixlore.dev>
In-Reply-To: <436053@nixpkgs.nixlore.dev>
References: <436053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436053#issuecomment-3221795726
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since around the time of change, by computer freezes after waking up (#413932) from hibernate. Going to try unloading the module before hibernating see if that helps.
