From: "highghlow" <highghlow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build x86_64-linux desktop with 32-bit pulseaudio anymore
Date: Thu, 05 Nov 2026 21:23:14 +0000
Message-ID: <581666.c6669906455@nixpkgs.nixlore.dev>
In-Reply-To: <581666@nixpkgs.nixlore.dev>
References: <581666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581666#issuecomment-6669906455
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that I've hit the same root cause in my #583680 . It isn't quite a duplicate, but is still caused by pkgsi686Linux.
