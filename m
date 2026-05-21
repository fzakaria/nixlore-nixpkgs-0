From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cliproxyapi: init at 6.5.54
Date: Thu, 21 May 2026 02:18:06 +0000
Message-ID: <468983.r4333447424@nixpkgs.nixlore.dev>
In-Reply-To: <468983@nixpkgs.nixlore.dev>
References: <468983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468983#pullrequestreview-4333447424
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think packaging this in nixpkgs could be problematic because it appears to turn consumer CLI subscriptions into an API proxy, which may violate the terms of service of some providers. I’d be cautious about merging or distributing it unless the licensing and ToS implications are clearly reviewed
