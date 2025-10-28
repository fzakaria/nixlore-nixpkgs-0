From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebsockets: apply patches for CVE-2025-11677 and CVE-2025-11678
Date: Tue, 28 Oct 2025 21:03:47 +0000
Message-ID: <456575.c3458476390@nixpkgs.nixlore.dev>
In-Reply-To: <456575@nixpkgs.nixlore.dev>
References: <456575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456575#issuecomment-3458476390
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

4.4.0 seems to have an API change so it's probably not something we want to backport to stable. 4.4.1 will also need the patches from what I can see because they are not yet included. So maybe we go ahead with the security fixes and then we bump to the 4.4.x branch?
