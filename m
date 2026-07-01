From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onlyoffice-documentserver: use icu78
Date: Wed, 01 Jul 2026 09:28:18 +0000
Message-ID: <537160.c4852716511@nixpkgs.nixlore.dev>
In-Reply-To: <537160@nixpkgs.nixlore.dev>
References: <537160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537160#issuecomment-4852716511
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Beware that on the current staging-next #535855 nodejs uses icu 77 again 🤕 So after this merges, I expect we revert it on staging-next.

Ah, I hadn't seen that, thanks ;) . So after merging this to master, I'd wait for master to be merged into staging-next again, and then PR the revert to that? (probably I'd revert only the first two changes and keep the last one in case we want to override icu again in the future)
