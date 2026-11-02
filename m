From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dartsim: build with c++17
Date: Mon, 02 Nov 2026 08:42:25 +0000
Message-ID: <581945.c6572808287@nixpkgs.nixlore.dev>
In-Reply-To: <581945@nixpkgs.nixlore.dev>
References: <581945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581945#issuecomment-6572808287
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I did not notice it was not building anymore.

dartsim 6.20 is fine with c++20, but require a newer imgui than what we currently have, and I just noticed that #505089 is still not merged :/

I guess the right move would be to update both then.
