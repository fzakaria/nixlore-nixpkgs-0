From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcachefs: Disable in-tree module.
Date: Wed, 15 Oct 2025 16:52:45 +0000
Message-ID: <451474.c3407407244@nixpkgs.nixlore.dev>
In-Reply-To: <451474@nixpkgs.nixlore.dev>
References: <451474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451474#issuecomment-3407407244
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, we might have to hold off on this until after branchoff, since 6.18 probably won't be the default LTS for 25.11.

I still contend that the external module is the only correct module for people to be using these days, and of course we're going to continue defaulting bcachefs users to a kernel that can use the external module (though hopefully we stop defaulting them to `_latest` with 6.18). But I don't know if we can just disable bcachefs on the main default LTS kernel of NixOS (even if we don't recommend, or default to, that configuration).
