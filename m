From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/thunderbird: add languagePacks config
Date: Tue, 06 Jan 2026 02:14:43 +0000
Message-ID: <473129.c3712831535@nixpkgs.nixlore.dev>
In-Reply-To: <473129@nixpkgs.nixlore.dev>
References: <473129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473129#issuecomment-3712831535
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not use the NixOS module to configure Thunderbird so I can't really comment on whether it works. But the PR seems to be an honest replication of the Firefox PR.

I'd prefer if the list of languages would be fetched with an update script instead of requiring an update if/when a new language is added or removed. But Firefox module doesn't do it this way either, so probably not a blocker.

I hope someone more knowledgeable chimes in here though.
