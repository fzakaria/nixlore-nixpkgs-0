From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafanaPlugins: fix update script writing wrong zipHash
Date: Tue, 13 Oct 2026 22:54:40 +0000
Message-ID: <572162.c6156932410@nixpkgs.nixlore.dev>
In-Reply-To: <572162@nixpkgs.nixlore.dev>
References: <572162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572162#issuecomment-6156932410
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea, the proper thing would be to have the script rewrite the whole `zipHash` entirely, based on what is available, rather than expecting to find the type of package that was previously present.

But yea, you're right about how Ryan works ^^
