From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox, thunderbird: enable LTO on Darwin
Date: Wed, 21 Jan 2026 10:32:10 +0000
Message-ID: <457369.c3777354687@nixpkgs.nixlore.dev>
In-Reply-To: <457369@nixpkgs.nixlore.dev>
References: <457369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457369#issuecomment-3777354687
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Building a browser without LTO/PGO is not worth it today. They're the only relevant feature path we should test for once we support them.

This PR still leaves PGO disabled for darwin.
