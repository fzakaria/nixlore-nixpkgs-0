From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMozillaMach: fix darwin build for 140.x
Date: Wed, 27 May 2026 10:16:17 +0000
Message-ID: <524663.c4553610408@nixpkgs.nixlore.dev>
In-Reply-To: <524663@nixpkgs.nixlore.dev>
References: <524663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524663#issuecomment-4553610408
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We usually avoid conditional patch application across platforms

Yes.  The main reason is detection of when the patch doesn't apply anymore.  Though 140.x is probably relatively safe in this respect from now on.  To be clear, I think either way is OK in this case, so let's not spend much energy on it.
