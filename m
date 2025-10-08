From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages: migrate to by-name
Date: Wed, 08 Oct 2025 14:13:04 +0000
Message-ID: <449896.c3381751702@nixpkgs.nixlore.dev>
In-Reply-To: <449896@nixpkgs.nixlore.dev>
References: <449896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449896#issuecomment-3381751702
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess it would be best to schedule a time window.

I don't think that *must* be done, necessarily. It's also possible to just kick out everything touching python from the merge queue while waiting on CI to finish after the final push here. Merges are not instant anymore.
