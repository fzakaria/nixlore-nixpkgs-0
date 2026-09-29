From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] materia-theme: reinit without gtk-engine-murrine
Date: Tue, 29 Sep 2026 18:08:14 +0000
Message-ID: <556957.c5895882848@nixpkgs.nixlore.dev>
In-Reply-To: <556957@nixpkgs.nixlore.dev>
References: <556957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556957#issuecomment-5895882848
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You will need prepare this in three commits:
- Adding yourself as the reviewer
- Adding materia-theme and removing the associated `throw`
- Adding materia-theme-transparent and removing the associated `throw`

Here is the PR that removed this package for reference: #544598
