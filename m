From: "PrismKitty" <PrismKitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orca-slicer: drop gcc-unwrapped
Date: Fri, 16 Oct 2026 15:45:45 +0000
Message-ID: <557126.c6219158020@nixpkgs.nixlore.dev>
In-Reply-To: <557126@nixpkgs.nixlore.dev>
References: <557126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557126#issuecomment-6219158020
X-GitHub-Login: PrismKitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@liberodark @zraexy this has approvals from two of the package's maintainers and the merge-bot eligible label

**Action:** Could someone please trigger the merge bot?

It would also help to backport it to release-26.05. Until then, anyone on stable who uses the Bambu network plugin has to override orca-slicer, which means building it from source on every channel bump
