From: "thenhnn" <thenhnn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] helium: init at 0.4.6.1
Date: Sun, 28 Sep 2025 14:17:56 +0000
Message-ID: <444577.c3343526423@nixpkgs.nixlore.dev>
In-Reply-To: <444577@nixpkgs.nixlore.dev>
References: <444577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444577#issuecomment-3343526423
X-GitHub-Login: thenhnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it make sense to compile Helium from sources? I do not think it's good idea to just trust project-provided appimage for such security-sensitive application. Helium seems to release quite often though. (Maybe it's possible to compile most of base, v8, blink in chromium derivation and then share object files? That will benefit ungoogled-chromium too)
