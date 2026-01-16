From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qcad: fix icon attribute in desktop file for proper display
Date: Fri, 16 Jan 2026 12:28:44 +0000
Message-ID: <480678.c3759817172@nixpkgs.nixlore.dev>
In-Reply-To: <480678@nixpkgs.nixlore.dev>
References: <480678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480678#issuecomment-3759817172
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing this as a whole patch file for a one line change seems super overkill imo, this could easily be done with `substituteInPlace`
