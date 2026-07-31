From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `$out/skills` vs `$out/share/$pname/skills`
Date: Fri, 31 Jul 2026 15:53:07 +0000
Message-ID: <547426.c5144817382@nixpkgs.nixlore.dev>
In-Reply-To: <547426@nixpkgs.nixlore.dev>
References: <547426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547426#issuecomment-5144817382
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the beginning I just put it anywhere, but having a more consistent system would be better ofc.
While practical, the `$out/skills` directory is a bit ugly since it doesn't follow the typical file tree. So either we place it in a separate output, as suggested by @SandaruKasa or we put it in `$out/share/$pname/skills`.
Personally, I prefer the latter since it keeps things simple, and if we are using the skill of the package, we are usually also installing the package itself for its binary or library.
