From: "RSWilli" <RSWilli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go_1_25: v1.25.3 on 25.05 but v1.25.2 on master
Date: Tue, 04 Nov 2025 09:11:56 +0000
Message-ID: <456759.c3484775289@nixpkgs.nixlore.dev>
In-Reply-To: <456759@nixpkgs.nixlore.dev>
References: <456759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456759#issuecomment-3484775289
X-GitHub-Login: RSWilli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you want to consume the latest Go toolchain downsteam earlier, use an overlay.

Will do.

> The backports are done manually and it is not a mass rebuild for the stable branch

But is go_latest a mass rebuild on master? I get that an update to go_1_25 triggers a mass rebuild, but shouldn't go_lastest be able to be updated? AFAIU go_latest use is restricted in nixpkgs
