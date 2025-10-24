From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scopehal-apps: build fix
Date: Fri, 24 Oct 2025 14:45:13 +0000
Message-ID: <454171.c3443542549@nixpkgs.nixlore.dev>
In-Reply-To: <454171@nixpkgs.nixlore.dev>
References: <454171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454171#issuecomment-3443542549
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> line 36, 37 and 41 should ideally be inherits.

@SuperSandro2000 Those line changes seem to be quite cosmetic. Are they really worth including here? Also, at best line 41 would be an assignment, only removing the string wrapper.

> Also we should probably just drop the werror here https://github.com/ngscopeclient/scopehal-apps/blob/47ce3fbf919aacd47e4fe3fecba084a2ed808023/CMakeLists.txt#L99 to not add more and more warning ignores

I'm pretty sure upstream will fix that new warning in the coming releases. From what I understand this appeared with new clang. I don't think a patch is necessary here, but let me know if you disagree.
