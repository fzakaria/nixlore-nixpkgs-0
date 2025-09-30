From: "John-Toohey" <John-Toohey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: guile: Texinfo documentation not accessible
Date: Tue, 30 Sep 2025 18:55:39 +0000
Message-ID: <440377.c3353414951@nixpkgs.nixlore.dev>
In-Reply-To: <440377@nixpkgs.nixlore.dev>
References: <440377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440377#issuecomment-3353414951
X-GitHub-Login: John-Toohey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, apologies! I have found a partial solution to this problem. I think the
issue is with Home Manager.

I had installed it through Home Manager, and it didn't find the info pages.
However, installing it through `environment.systemPackages` yields no such issue.

I suppose this means I should close this issue now.

Thank you for your help!
