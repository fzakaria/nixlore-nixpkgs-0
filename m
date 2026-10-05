From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustical: 0.16.4 -> 0.16.5
Date: Mon, 05 Oct 2026 18:36:44 +0000
Message-ID: <570493.c6000732642@nixpkgs.nixlore.dev>
In-Reply-To: <570493@nixpkgs.nixlore.dev>
References: <570493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570493#issuecomment-6000732642
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes GHSA-9cp5-7crm-9cf7. haven't looked at whether the affected code is in 0.12 and thus needs a backport to stable.

edit: i'm not 100% certain, but reading the 0.12 code, it looks like it's correctly indexing these queries on principal, so this shouldn't affect that version.
