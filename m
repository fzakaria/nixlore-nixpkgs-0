From: "gabevenberg" <gabevenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: add option to disable STEP compression.
Date: Sat, 15 Nov 2025 09:26:05 +0000
Message-ID: <460055.c3536248083@nixpkgs.nixlore.dev>
In-Reply-To: <460055@nixpkgs.nixlore.dev>
References: <460055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460055#issuecomment-3536248083
X-GitHub-Login: gabevenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is mostly a duplicate of #410513

Sorry, must not have searched enough before making this one.
That said, this PR still runs `stepreduce` even when compression is turned off.
