From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsUnfree: init
Date: Fri, 19 Sep 2025 15:38:44 +0000
Message-ID: <435082.c3312681785@nixpkgs.nixlore.dev>
In-Reply-To: <435082@nixpkgs.nixlore.dev>
References: <435082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435082#issuecomment-3312681785
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @tomberek wdyt about framing this in the "Builder" terms? https://github.com/NixOS/nixpkgs/pull/437723/files#r2361011957

That would be technically better, but pretty bad user interface and likely cause more confusion in most cases. I've played with that variation of that pattern for some things (eg: withPython3Packages.requests.click.numpy which was nice for small scale things). The fully generic approach needs just as much expertise/knowledge and typing and complexity as the explicit configuration options we have. I see the builder approach as a concession to UX for the 98% of cases to be easy.
