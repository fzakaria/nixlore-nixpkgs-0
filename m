From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation: Add support for passing credentials
Date: Fri, 22 Aug 2025 14:19:20 +0000
Message-ID: <435886.c3214543752@nixpkgs.nixlore.dev>
In-Reply-To: <435886@nixpkgs.nixlore.dev>
References: <435886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435886#issuecomment-3214543752
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't this create a store path which will hold the private credentials? Those would be world-readable by all users of the system.
