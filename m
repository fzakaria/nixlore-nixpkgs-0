From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acli: init at 1.3.7
Date: Wed, 03 Dec 2025 15:55:55 +0000
Message-ID: <446714.c3607552958@nixpkgs.nixlore.dev>
In-Reply-To: <446714@nixpkgs.nixlore.dev>
References: <446714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446714#issuecomment-3607552958
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the packaging to apply `buildFHSenv` only on Linux. Since macOS has a standard dynamic linker available, `acli` should run correctly even when it invokes unpatched binaries. I tested this on aarch64-darwin and it works as expected on my end.

@wlritchi @masrlinu Could you please test?
