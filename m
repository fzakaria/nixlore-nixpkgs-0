From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cantor: fix dependencies
Date: Fri, 04 Sep 2026 20:38:04 +0000
Message-ID: <544033.c5546179043@nixpkgs.nixlore.dev>
In-Reply-To: <544033@nixpkgs.nixlore.dev>
References: <544033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544033#issuecomment-5546179043
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually not so sure about that, now every single binary has PCRE on rpath, even though only the Julia one apparently actually depends on it? But also, does it dlopen the library or something? If so, `patchelf --add-needed` should do the right thing rpath wise.
