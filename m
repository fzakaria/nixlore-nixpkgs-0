From: "bptato" <bptato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chawan: 0.2.2 -> 0.3.0
Date: Sun, 23 Nov 2025 15:00:54 +0000
Message-ID: <464253.c3568042952@nixpkgs.nixlore.dev>
In-Reply-To: <464253@nixpkgs.nixlore.dev>
References: <464253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464253#issuecomment-3568042952
X-GitHub-Login: bptato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apropos mancha, could you please try removing the mancha patch (including the wrapper thing in postInstall) and see if it still works?  The patch is a crude hack with unclear purposes that is [causing issues](https://todo.sr.ht/~bptato/chawan/49) - also reported here: #346082
(Also note: the dependencies in buildInputs aren't used since 0.2.0.)
