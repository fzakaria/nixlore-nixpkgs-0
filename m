From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldb: backport export trie fixes to LLDB 22 and older
Date: Fri, 11 Sep 2026 00:52:35 +0000
Message-ID: <560288.c5627690330@nixpkgs.nixlore.dev>
In-Reply-To: <560288@nixpkgs.nixlore.dev>
References: <560288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560288#issuecomment-5627690330
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@booxter, it should be fixed now. I confirmed LLDB 18–22 built. I had to adapt the patch to 22 because it didn’t apply cleanly. Otherwise, it applies to LLVM 18–21 fine. Swift already has a variant of the patch for once this gets merged.
