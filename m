From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] uv: use only the system CA store
Date: Thu, 29 Oct 2026 10:59:32 +0000
Message-ID: <579622.c6494851141@nixpkgs.nixlore.dev>
In-Reply-To: <579622@nixpkgs.nixlore.dev>
References: <579622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579622#issuecomment-6494851141
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm backwards incompatible changes to 26.05 are not a good idea, despite 26.11 being so close.
AFAIK there is no "prefer system certs, fallback to bundle" flag.
