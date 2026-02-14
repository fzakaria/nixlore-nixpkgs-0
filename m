From: "daskladas" <daskladas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixmate: init at 0.7.2
Date: Sat, 14 Feb 2026 16:07:18 +0000
Message-ID: <490346.c3902108294@nixpkgs.nixlore.dev>
In-Reply-To: <490346@nixpkgs.nixlore.dev>
References: <490346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490346#issuecomment-3902108294
X-GitHub-Login: daskladas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks again for putting this together, really appreciate the effort!

Quick heads up: I just pushed a few fixes to main that users had been asking for — rebuild timer was broken (kept ticking after completion), and several modules had /etc/nixos hardcoded which locked out anyone with a custom config path. Nothing breaking, just bugfixes + a new settings entry.

I'll hold off on tagging v0.7.3 until your PR lands so you don't have to update again. Let me know if you need anything from my side!
