From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klipper: fix cross runtime behavior
Date: Tue, 21 Apr 2026 17:15:39 +0000
Message-ID: <512114.c4290469415@nixpkgs.nixlore.dev>
In-Reply-To: <512114@nixpkgs.nixlore.dev>
References: <512114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512114#issuecomment-4290469415
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Let me know if you can think of a better implementation than what I've provided.

yeah... well, it would be nicer to drop a patched version of that script only in case we are building cross

otherwise imo it does introduce some tech debt with that cross-phase file juggling — but it is tolerable.
do you want to make changes I proposed?
