From: "scottstephens" <scottstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tpm2: Documentation changes
Date: Mon, 10 Aug 2026 01:35:11 +0000
Message-ID: <509127.c5234968793@nixpkgs.nixlore.dev>
In-Reply-To: <509127@nixpkgs.nixlore.dev>
References: <509127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509127#issuecomment-5234968793
X-GitHub-Login: scottstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like you to add a section about how to choose a resource manager, that basically says upstream has no clear and up-to-date guidance on which one to use, but we know: (1) the kernel RM doesn't support session un-gapping and (2) the kernel RM has seen somewhat higher maintenance activity since 2020.
