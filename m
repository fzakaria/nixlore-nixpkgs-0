From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: veloren
Date: Mon, 04 Aug 2025 22:08:10 +0000
Message-ID: <431034.c3152539099@nixpkgs.nixlore.dev>
In-Reply-To: <431034@nixpkgs.nixlore.dev>
References: <431034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431034#issuecomment-3152539099
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seams like your internet connection is the issue here. To be specific the connection to gitlab.com.

It appears you are still on Veloren 0.16.0: `/build/veloren-0.16.0-vendor/` (from the logs you pasted)

> The download works for me, but the compilation fails with:

That looks like https://github.com/NixOS/nixpkgs/issues/394551.
