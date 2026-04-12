From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.11] flatpak: 1.16.2 -> 1.16.6
Date: Sun, 12 Apr 2026 10:02:24 +0000
Message-ID: <507860.c4231260018@nixpkgs.nixlore.dev>
In-Reply-To: <507860@nixpkgs.nixlore.dev>
References: <507860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507860#issuecomment-4231260018
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xdg-desktop-portal runs some integration tests that are not possible in an Actions container, therefore all dependents fail as well
