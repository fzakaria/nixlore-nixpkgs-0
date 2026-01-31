From: "TheConcierge" <TheConcierge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.inky: init at 2.3.0
Date: Sat, 31 Jan 2026 04:59:57 +0000
Message-ID: <482926.c3827504740@nixpkgs.nixlore.dev>
In-Reply-To: <482926@nixpkgs.nixlore.dev>
References: <482926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482926#issuecomment-3827504740
X-GitHub-Login: TheConcierge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you tried adding `pytestCheckHook` to `nativeCheckInputs`?

I added it to both. I needed an extra dependency (`mock`) for `gpiodevice`, but both seemed to pass just fine. 

I think I addressed everything, let me know if there was anything that I missed!
