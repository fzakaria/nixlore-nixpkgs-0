From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs30-small: init at 30.2
Date: Wed, 19 Nov 2025 02:55:45 +0000
Message-ID: <460970.c3550439799@nixpkgs.nixlore.dev>
In-Reply-To: <460970@nixpkgs.nixlore.dev>
References: <460970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460970#issuecomment-3550439799
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added `libxml2` to the closure, with the justification being that it enables `eww` to function and adds <2MB to the total closure with no additional dependents.
