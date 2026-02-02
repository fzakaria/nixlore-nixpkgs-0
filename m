From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reproducible builds: nondeterministic NT_GNU_BUILD_ID in qt/kde packages
Date: Mon, 02 Feb 2026 15:06:01 +0000
Message-ID: <436703.c3835685188@nixpkgs.nixlore.dev>
In-Reply-To: <436703@nixpkgs.nixlore.dev>
References: <436703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436703#issuecomment-3835685188
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

likely this is caused by nondeterminisms that are later stripped out. Perhaps we should try reproducing with `dontStrip = false`.
