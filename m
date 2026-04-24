From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aider-chat: use Python 3.13
Date: Fri, 24 Apr 2026 13:46:47 +0000
Message-ID: <512977.c4313670131@nixpkgs.nixlore.dev>
In-Reply-To: <512977@nixpkgs.nixlore.dev>
References: <512977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512977#issuecomment-4313670131
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I know Aider has worked with Python 3.13 for a long time, but its Python 3.14 compatibility is still unknown. Since Python 3.14 may become the default at some point, I suggest pinning it to python313 instead of python3

If the tests or some dependency breaks we can pin it to Python 3.13. I don't think this should be a concern at the moment.
