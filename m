From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jawiki-all-titles-in-ns0: 0-unstable-2025-10-01 -> 0-unstable-2025-11-01
Date: Sun, 02 Nov 2025 19:36:31 +0000
Message-ID: <457532.c3478217237@nixpkgs.nixlore.dev>
In-Reply-To: <457532@nixpkgs.nixlore.dev>
References: <457532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457532#issuecomment-3478217237
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason why the merge bot doesn't work here, is because `hydraPlatforms = [ ]`. This will make the maintainer entry disappear for the new merge bot that we switched to over the weekend.

We will eventually be able to fix that, but not in the short term, I think.

If there is no license problem, you might want to remove the hydraPlatforms thing temporarily.
