From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logind: migrate to settings option
Date: Thu, 21 Aug 2025 20:15:53 +0000
Message-ID: <435407.c3211950801@nixpkgs.nixlore.dev>
In-Reply-To: <435407@nixpkgs.nixlore.dev>
References: <435407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435407#issuecomment-3211950801
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh hey, more rfc 42 in systemd things, love to see it! I'll take a closer look tomorrow, but the over all approach looks reasonable enough. Care needs to be taken to ensure things like nixos VM tests still evaluate, though the rename redirects already do help a lot in that regard. I'll take a closer look once i have the time.
