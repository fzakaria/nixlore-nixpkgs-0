From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: globalprotect-openconnect
Date: Wed, 08 Oct 2025 00:46:45 +0000
Message-ID: <449488.c3379199576@nixpkgs.nixlore.dev>
In-Reply-To: <449488@nixpkgs.nixlore.dev>
References: <449488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449488#issuecomment-3379199576
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After qtwebengine was marked insecure in d89ab7ff0799e518a351ece97a4c784677dc2979, I have moved on to version 2.x and no longer try to build or use version 1.x.

`git log -p origin/nixos-unstable --grep cmake.*4 -i` turns up lots of examples of folks working around what I'm guessing is this same issue in other packages; perhaps you can try something along these lines?
