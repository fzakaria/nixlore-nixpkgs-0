From: "hukaidong" <hukaidong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: 1.5.11 -> 1.6.42
Date: Wed, 24 Sep 2025 00:16:02 +0000
Message-ID: <445315.c3325967294@nixpkgs.nixlore.dev>
In-Reply-To: <445315@nixpkgs.nixlore.dev>
References: <445315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445315#issuecomment-3325967294
X-GitHub-Login: hukaidong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Gotcha, I'll try that. I've just assumed this package should've taken care of it, given it's the first thing that happens when I run it. Maybe it should be documented somewhere? Or maybe wrap the executable which verifies that `code-agent` is installed properly? It's the first time I'm using this editor, so I didn't know it has some specific requirements.

My concern is that it will make this package depends on an externally maintained package, which is a warning to me. And
also I believe that making document to explain the requirement of installation is a good idea, while it is out of the scope
to this commit, which updates source url location and checksums other than making changes to the source code
