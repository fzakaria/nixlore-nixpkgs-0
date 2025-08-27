From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piliplus: init at 1.1.4.1
Date: Wed, 27 Aug 2025 14:21:02 +0000
Message-ID: <436676.rc2304089003@nixpkgs.nixlore.dev>
In-Reply-To: <436676.rc2303794842@nixpkgs.nixlore.dev>
References: <436676@nixpkgs.nixlore.dev> <436676.rc2303794842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436676#discussion_r2304089003
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/piliplus/pubspec.lock.json b/pkgs/by-name/pi/piliplus/pubspec.lock.json

There is `autoDepsList` but its usage in nixpkgs is opposed because it requires importing from derivation.
