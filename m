From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldb: backport export trie fixes to LLDB 22 and older
Date: Wed, 09 Sep 2026 01:30:20 +0000
Message-ID: <560288.c5594384442@nixpkgs.nixlore.dev>
In-Reply-To: <560288@nixpkgs.nixlore.dev>
References: <560288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560288#issuecomment-5594384442
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems very broken. Have you tried it yourself?

First, all patches fail to apply because of the wrong `sourceRoot`. If this is fixed, 22 still fails for me.
