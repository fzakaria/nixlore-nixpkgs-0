From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration: restart units that see a stale /etc when using etc-overlay
Date: Thu, 27 Aug 2026 15:06:39 +0000
Message-ID: <556436.c5441099021@nixpkgs.nixlore.dev>
In-Reply-To: <556436@nixpkgs.nixlore.dev>
References: <556436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556436#issuecomment-5441099021
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to wrap my head around this, does this only change things if you had a ns that bind-mounted something to /etc in its ns?
