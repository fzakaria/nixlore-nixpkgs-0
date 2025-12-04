From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchdarcs: add mirror support
Date: Thu, 04 Dec 2025 08:59:12 +0000
Message-ID: <467172.c3610967837@nixpkgs.nixlore.dev>
In-Reply-To: <467172@nixpkgs.nixlore.dev>
References: <467172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467172#issuecomment-3610967837
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why would you use the fetcher on a file instead of a repository?

Developing locally this comes up. If I am working on several tweaks at once across projects, sometimes it’s easier to test the integration by pointing to the local filesystem. This isn’t great long-term, but is a viable strategy temporarily.
