From: "scottstephens" <scottstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tpm2: Documentation changes
Date: Wed, 17 Jun 2026 18:23:43 +0000
Message-ID: <509127.c4733911780@nixpkgs.nixlore.dev>
In-Reply-To: <509127@nixpkgs.nixlore.dev>
References: <509127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509127#issuecomment-4733911780
X-GitHub-Login: scottstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so it seems our efforts to get a good answer to the question have failed. Or at least not succeeded yet.

I think I'd go ahead with your original plan of including example configs for both resource managers. I think it'd also be helpful to add a section about how to choose a resource manager, that basically says upstream has no clear and up-to-date guidance on which one to use, but we know: (1) the kernel RM doesn't support session un-gapping and (2) the kernel RM has seen somewhat higher maintenance activity since 2020.
