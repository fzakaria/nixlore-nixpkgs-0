From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefoxpwa: fix build failure with wrapper
Date: Thu, 04 Jun 2026 21:58:57 +0000
Message-ID: <525720.c4626407890@nixpkgs.nixlore.dev>
In-Reply-To: <525720@nixpkgs.nixlore.dev>
References: <525720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525720#issuecomment-4626407890
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, thanks for the explanation. I suppose a more general solution will be to add `mkdir -p "$out/${libDir}"` before `touch "$out/${libDir}/is-packaged-app"` here, right?

Either should be fine. Would be good if this got moving quickly though, since it is somewhat breaking.
