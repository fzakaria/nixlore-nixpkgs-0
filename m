From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: Resolve names late
Date: Sun, 12 Oct 2025 17:35:22 +0000
Message-ID: <451411.r3329232442@nixpkgs.nixlore.dev>
In-Reply-To: <451411@nixpkgs.nixlore.dev>
References: <451411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451411#pullrequestreview-3329232442
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you! The udev rule writing needs an overhaul, the big script is super unreadable and probably should just defer to `udevCheckHook` here, but that is a cleanup for another time. For now, this patch is good and important.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
