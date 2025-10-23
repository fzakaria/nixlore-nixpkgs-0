From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scopehal-apps: build fix
Date: Thu, 23 Oct 2025 23:42:54 +0000
Message-ID: <454171.r3373446341@nixpkgs.nixlore.dev>
In-Reply-To: <454171@nixpkgs.nixlore.dev>
References: <454171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454171#pullrequestreview-3373446341
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

line 36, 37 and 41 should ideally be inherits.

Also we should probably just drop the werror here https://github.com/ngscopeclient/scopehal-apps/blob/47ce3fbf919aacd47e4fe3fecba084a2ed808023/CMakeLists.txt#L99 to not add more and more warning ignores
