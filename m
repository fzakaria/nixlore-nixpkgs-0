From: "snifexx" <snifexx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hare: modified hook: added support for tools; hare-update: init at 0.26.0.0
Date: Wed, 01 Jul 2026 15:05:24 +0000
Message-ID: <536666.c4856697872@nixpkgs.nixlore.dev>
In-Reply-To: <536666@nixpkgs.nixlore.dev>
References: <536666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536666#issuecomment-4856697872
X-GitHub-Login: snifexx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to recap the changes, since the initial comment is outdated: I modified hareHook, instead of adding a new one, to support $HARE_TOOLSHOOK. I added hare-update as a standalone package instead of inside a hareTools subdirectory.
