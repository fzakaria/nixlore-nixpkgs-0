From: "so-lar-is" <so-lar-is@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ut1999: Add bonus content from second ISO
Date: Mon, 20 Apr 2026 20:39:08 +0000
Message-ID: <511365.c4284127815@nixpkgs.nixlore.dev>
In-Reply-To: <511365@nixpkgs.nixlore.dev>
References: <511365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511365#issuecomment-4284127815
X-GitHub-Login: so-lar-is
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's what I meant, yeah. I only just realized that the libraries weren't actually getting copied on Darwin. I've pushed a fix, can you test it again? I'll squash the commits once everything works.
