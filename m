From: "ksladowski" <ksladowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: protontricks: can't install visual C++ runtime libraries
Date: Mon, 09 Mar 2026 20:04:09 +0000
Message-ID: <479497.c4026525067@nixpkgs.nixlore.dev>
In-Reply-To: <479497@nixpkgs.nixlore.dev>
References: <479497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479497#issuecomment-4026525067
X-GitHub-Login: ksladowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's the FHS environment for proton specifically I think (if I understand that correctly).

My solution is to run ``WINE="/run/current-system/sw/bin/wine64" protontricks --gui``. My notes say I got that from this thread but I don't see it mentioned here. Requires me to install wine separately though, so next time I need this I'll try installing d3dcompiler_47 first
