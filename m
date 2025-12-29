From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gparted: add full variant
Date: Mon, 29 Dec 2025 04:29:25 +0000
Message-ID: <474460.c3695401120@nixpkgs.nixlore.dev>
In-Reply-To: <474460@nixpkgs.nixlore.dev>
References: <474460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474460#issuecomment-3695401120
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please squash into one commit like:

`gparted: make runtime tools overridable and add full variant`

Or two commits:

`gparted: make runtime tools overridable`
`gparted-full: init`

The latter will let ofborg build `gparted-full` so it would be preferable.
