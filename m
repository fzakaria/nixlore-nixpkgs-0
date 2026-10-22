From: "tgarea" <tgarea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: aggregateModules fails when external kernel modules lack .ko.cer files
Date: Thu, 22 Oct 2026 12:15:18 +0000
Message-ID: <575192.c6340487894@nixpkgs.nixlore.dev>
In-Reply-To: <575192@nixpkgs.nixlore.dev>
References: <575192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575192#issuecomment-6340487894
X-GitHub-Login: tgarea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also finding this issue on my machines where the only kernel modules in use are `kvm_intel` and `kvm_amd`
> oops, maybe disregard, my intel machine is able to rebuild. amd is still borked
