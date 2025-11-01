From: "typedrat" <typedrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dragonflydb: 0.1.0 -> 1.34.2
Date: Sat, 01 Nov 2025 04:20:33 +0000
Message-ID: <452792.c3475746699@nixpkgs.nixlore.dev>
In-Reply-To: <452792@nixpkgs.nixlore.dev>
References: <452792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452792#issuecomment-3475746699
X-GitHub-Login: typedrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We were asked about this change because of the NixOS release freeze. I would say, we can still update it, as having a more up-to-date package that receives security updates.
> 
> Tho, have you tested that the NixOS module still works and does the automatic migration of the data directory work? I see no comment that this was tested in this PR. Could you please also add a release note entry.

Can confirm that the NixOS module still works at a fundamental level, but I haven't exercised every option. The options-to-flags mapping seems current from a quick glance over the docs.

Haven't tested data dir migration.
