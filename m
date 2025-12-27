From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-25.11] apple-sdk: drop `FamilyDisplayName`
Date: Sat, 27 Dec 2025 09:08:16 +0000
Message-ID: <472778.c3693851406@nixpkgs.nixlore.dev>
In-Reply-To: <472778@nixpkgs.nixlore.dev>
References: <472778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472778#issuecomment-3693851406
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aah, now I see that it's most likely an impurity triggered by OS update.  (verified that this merge doesn't seem to affect the failure)
