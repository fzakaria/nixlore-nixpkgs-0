From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMozillaMach: use nss-esr (3.112.x) for 140esr (and older)
Date: Wed, 27 Aug 2025 06:10:55 +0000
Message-ID: <436130.c3226866389@nixpkgs.nixlore.dev>
In-Reply-To: <436130@nixpkgs.nixlore.dev>
References: <436130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436130#issuecomment-3226866389
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Configure still passes even on `thunderbird-128.unwrapped`, even though we probably don't case about 128 ESR derivates anymore.

We'll certainly want to do _something_ on 25.05, at the very least update within 3.101.x
