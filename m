From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldb: backport export trie fixes to LLDB 22 and older
Date: Sat, 12 Sep 2026 00:48:19 +0000
Message-ID: <560288.c5642289330@nixpkgs.nixlore.dev>
In-Reply-To: <560288@nixpkgs.nixlore.dev>
References: <560288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560288#issuecomment-5642289330
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I built everything on Darwin with the updated patches (instead of relying on my Swift’s LLVM fork to verify). I did the backport by checking out LLVM at the `llvmorg-19.1.17` tag and replacing the implementation with the one from LLVM 23 (using good ol’ copy and paste). Fortunately, the API of `ParseTrieEntries` had stayed mostly the same.
