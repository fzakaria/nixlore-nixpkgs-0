From: "multivac61" <multivac61@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: drop toolchain references from the LTO libpython on darwin
Date: Fri, 02 Oct 2026 15:37:29 +0000
Message-ID: <569465.c5955825564@nixpkgs.nixlore.dev>
In-Reply-To: <569465@nixpkgs.nixlore.dev>
References: <569465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569465#issuecomment-5955825564
X-GitHub-Login: multivac61
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was going through the system closure on my aarch64-darwin and found that python3 was pulling in the whole compiler toolchain. I do not know the internals of the darwin python build so would be nice if someone more knowledgeable would chime in. Thank you.
