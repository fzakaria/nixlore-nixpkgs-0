From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: fix build against CUDA 13.3+
Date: Wed, 30 Sep 2026 15:07:29 +0000
Message-ID: <568676.c5914029294@nixpkgs.nixlore.dev>
In-Reply-To: <568676@nixpkgs.nixlore.dev>
References: <568676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568676#issuecomment-5914029294
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This triggers no rebuilds, but I have a system with CUDA enabled which is currently doing a heavy rebuild. The plan is to test it against CUDA 13.3 and 13.4. The builds pass, now build dependencies.
