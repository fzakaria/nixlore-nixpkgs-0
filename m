From: "GodTamIt" <GodTamIt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mcpelauncher-client: failing to launch on with missing symbols from `libdecor`
Date: Thu, 09 Apr 2026 18:20:05 +0000
Message-ID: <507967.c4216481434@nixpkgs.nixlore.dev>
In-Reply-To: <507967@nixpkgs.nixlore.dev>
References: <507967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507967#issuecomment-4216481434
X-GitHub-Login: GodTamIt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Morxemplum it's possible...but I suspect there might be a mismatch in version between the library installed and the library the client was built with (expecting symbols that don't exist).
