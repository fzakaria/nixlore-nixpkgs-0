From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: fix hash
Date: Tue, 16 Dec 2025 13:02:08 +0000
Message-ID: <471200.c3660422524@nixpkgs.nixlore.dev>
In-Reply-To: <471200@nixpkgs.nixlore.dev>
References: <471200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471200#issuecomment-3660422524
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've uploaded the 2 latest sources to `gepbird-nixpkgs-review-gha.cachix.org`.

Old source with hash `sha256-3vXJnLqQz60Sq1A8lLW0x6xAoN3DneFYVsaHAD0nzng=`: `/nix/store/ircrpm93rd2glbh74s94awfa6dp7mfph-source`.

New source with hash `sha256-3vXJnLqQz60Sq1A8lLW0x6xAoN3DneFYVsaHAD0nzng=`: `/nix/store/ifkazb8fqh6wwsgsw9ja27rla77m7gwc-source`.

From glancing at diffoscope, this looks like the tag was just moved with many source code changes including bumps to node packages. I've reached out about this upstream (see below).
