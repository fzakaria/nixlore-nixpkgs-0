From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages: migrate to by-name
Date: Wed, 08 Oct 2025 14:10:18 +0000
Message-ID: <449896.c3381737076@nixpkgs.nixlore.dev>
In-Reply-To: <449896@nixpkgs.nixlore.dev>
References: <449896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449896#issuecomment-3381737076
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would expect these kinds of conflicts to be trivially / automatically solved when rebasing, because the respective file has just been renamed. That means review everything regularly. At the end, have the committer do a final rebase to resolve "conflicts". No need to re-run the script at this point.
