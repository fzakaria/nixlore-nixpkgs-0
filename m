From: "tasokait" <tasokait@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spoutwire: init at 0.4.5, pipedflow: init at 0.3.2
Date: Thu, 15 Oct 2026 00:12:03 +0000
Message-ID: <509289.c6181322550@nixpkgs.nixlore.dev>
In-Reply-To: <509289@nixpkgs.nixlore.dev>
References: <509289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509289#issuecomment-6181322550
X-GitHub-Login: tasokait
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hoshinolina it turned out, it was on their TODO list for supporting OpenGL, so my MR mainly accelerated that, currently there is a draft for getting FDs using NT handles, and the reviewer asked if KMT handles are still necessary and seemed open to it. I explained to them that usage of KMT handles is necessary, so a patch for KMT support is probably coming. therefore after the wine patch, the project gonna get renamed into spoutwire, how does this sound?
