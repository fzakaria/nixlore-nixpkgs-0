From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: 4.6.8 -> 4.7.2
Date: Fri, 21 Aug 2026 12:57:45 +0000
Message-ID: <554800.c5370078061@nixpkgs.nixlore.dev>
In-Reply-To: <554800@nixpkgs.nixlore.dev>
References: <554800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554800#issuecomment-5370078061
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abhin4v This is only true for large instances, and people operating these should read the NixOS release notes (therefore the entry) to understand the implications and take additional steps.

The goal of this module is always to require no manual steps for regular small instances. Asking everybody to manually run migrations would be against that goal. For 4.6.0 we did the same, btw.
