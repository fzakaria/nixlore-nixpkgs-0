From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Reinstate boot counting
Date: Fri, 29 May 2026 13:39:42 +0000
Message-ID: <447173.r4389950200@nixpkgs.nixlore.dev>
In-Reply-To: <447173@nixpkgs.nixlore.dev>
References: <447173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447173#pullrequestreview-4389950200
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested this on one machine; it reverted to an older generation, when testing a broken closure, correctly 🎉 

26.05 has been branched-off. So if the fix for the ENOSPACE issue in  https://github.com/NixOS/nixpkgs/pull/447173#pullrequestreview-4193200039 is good (@ElvishJerricco?), this might be good for master?

Reviewed-by: phaer <phaer@users.noreply.github.com>
