From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginxModules.acme: init at 0.4.1
Date: Tue, 11 Nov 2025 09:11:00 +0000
Message-ID: <433676.r3447006856@nixpkgs.nixlore.dev>
In-Reply-To: <433676@nixpkgs.nixlore.dev>
References: <433676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433676#pullrequestreview-3447006856
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I believe that the change from `/var/cache/nginx/acme` to `/var/nginx/acme` is critical, to avoid a really bad trap (when cache-wiping happens during a ACME service failure).
