From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steelix: add patch for correct grammar extensions on darwin
Date: Wed, 03 Jun 2026 17:10:23 +0000
Message-ID: <527139.c4614909557@nixpkgs.nixlore.dev>
In-Reply-To: <527139@nixpkgs.nixlore.dev>
References: <527139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527139#issuecomment-4614909557
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have no idea about themes but syntax highlighting definitely works already on NixOS for me using the latest `steelix` derivation from `master`. The issue this PR is solving is about syntax highlighting (or more specifically helix opening the grammar files) **on darwin**. Indeed on that architecture syntax highlighting **doesn't work** with the latest derivation from `master`.
