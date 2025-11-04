From: "justDeeevin" <justDeeevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] equibop: 2.1.7 -> 3.1.7
Date: Tue, 04 Nov 2025 19:38:24 +0000
Message-ID: <456790.c3487734912@nixpkgs.nixlore.dev>
In-Reply-To: <456790@nixpkgs.nixlore.dev>
References: <456790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456790#issuecomment-3487734912
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems build currently fails due to hash mismatch on `equibop-modules`. I had to override its `outputHash` to `sha256-EHufreIumqHAEf/SB85+XOGd9Ef5025o31jRH5VEZO0=` in order for it to build
