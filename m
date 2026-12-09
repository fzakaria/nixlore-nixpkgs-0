From: "lennartmueh" <lennartmueh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zammad: fix PGP integration
Date: Wed, 09 Dec 2026 09:32:08 +0000
Message-ID: <576760.c7546617118@nixpkgs.nixlore.dev>
In-Reply-To: <576760@nixpkgs.nixlore.dev>
References: <576760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576760#issuecomment-7546617118
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @meenzen, thanks for your work on this. I don't use zammad anymore, so I can't really help.

But to give you a pointer: I didn't use anything like `PGPKey.create!` as in your tests, but uploaded the key by clicking through the web UI. Could you test, that this way works since it's understandably not covered by the test?
