From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.sentencepiece: fix segfault on import for darwin
Date: Sun, 14 Dec 2025 20:54:44 +0000
Message-ID: <470582.c3652105941@nixpkgs.nixlore.dev>
In-Reply-To: <470582@nixpkgs.nixlore.dev>
References: <470582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470582#issuecomment-3652105941
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sarahec thank you for the clarification. I missed the `gdb` stacktrace in that comment (it was hidden and I wasn't paying attention). It makes sense, though I guess the proof is in the pudding and we'll see if the warning fix will be enough.
