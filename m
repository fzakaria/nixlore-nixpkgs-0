From: "cybardev" <cybardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyrefly: 0.28.1 -> 0.33.0
Date: Mon, 08 Sep 2025 16:48:59 +0000
Message-ID: <441113.c3267139305@nixpkgs.nixlore.dev>
In-Reply-To: <441113@nixpkgs.nixlore.dev>
References: <441113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441113#issuecomment-3267139305
X-GitHub-Login: cybardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spoke to upstream and they said that test expects a Python interpreter to be available. I am not sure what the best way to handle this would be. Here's what I think are my options:
- disable failing test(s)
- add a Python interpreter as dependency

I think the first one is better, because if I add e.g. `python313Full` and someone uses `python314`, the test doesn't prove anything for the interpreter it's being used with. But having tests is good, so... not sure... 😓
