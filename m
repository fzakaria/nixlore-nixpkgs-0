From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec: use full grep path
Date: Sat, 20 Sep 2025 21:19:23 +0000
Message-ID: <443167.c3315268893@nixpkgs.nixlore.dev>
In-Reply-To: <443167@nixpkgs.nixlore.dev>
References: <443167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443167#issuecomment-3315268893
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so if you don't set settings.lapi.credentialsFile then api.client.credentials_path is null and you get an error at derivation build time as opposed to an empty conditional check at runtime.

Ah ok, I see your point here now. Hm... let me try that out tomorrow. Thank you for pointing this out!
Nevertheless, I'd put that in another PR.

For other readers: Here's the link to the part of the official docs: https://docs.crowdsec.net/docs/next/configuration/crowdsec_configuration/#credentials_path
