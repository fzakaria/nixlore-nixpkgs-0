From: "thislooksfun" <thislooksfun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: Fix updater patch to align with the new updater
Date: Wed, 02 Dec 2026 08:47:36 +0000
Message-ID: <596428.r6147391117@nixpkgs.nixlore.dev>
In-Reply-To: <596428@nixpkgs.nixlore.dev>
References: <596428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596428#pullrequestreview-6147391117
X-GitHub-Login: thislooksfun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Building Discord from this PR fixes the launch issue for me on x86_64-linux.

Additionally, I tested aarch64-darwin: Discord launches just fine, but the auto-updater is not disabled. There is an existing issue & pr targeting that issue (#583412 / #583412).

Reviewed-by: thislooksfun <thislooksfun@users.noreply.github.com>
