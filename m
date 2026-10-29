From: "eprovst" <eprovst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix update script for multiviewer-for-f1 enable GPU acceleration and update to v2.16.1
Date: Thu, 29 Oct 2026 07:23:41 +0000
Message-ID: <579987.c6490614116@nixpkgs.nixlore.dev>
In-Reply-To: <579987@nixpkgs.nixlore.dev>
References: <579987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579987#issuecomment-6490614116
X-GitHub-Login: eprovst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got a reply from the Multiviewer team. The hash is apparently meant to obscure the URL (to prevent people from guessing unreleased versions) so cannot be computed directly. Their suggestion was to use the API call that is already in the script.

So I guess it is best to treat the entire URL as obscure and replace it in its entirety (as done in this PR) rather than add a bunch of, possibly fragile, parsing logic. I thus removed the comment stating that there might be a better way.
