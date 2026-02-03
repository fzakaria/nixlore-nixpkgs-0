From: "sinrohit-desco" <sinrohit-desco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix(meld): fix double wrapping
Date: Tue, 03 Feb 2026 10:26:07 +0000
Message-ID: <486500.c3840456508@nixpkgs.nixlore.dev>
In-Reply-To: <486500@nixpkgs.nixlore.dev>
References: <486500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486500#issuecomment-3840456508
X-GitHub-Login: sinrohit-desco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for the confusion here, I see that segfault is not because of double wrapping, it was actually because of DISPLAY not being set. Also ignore the comment about being using it in headless mode ( I confused it with something else).
