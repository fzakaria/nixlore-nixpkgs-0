From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freenet-core: init at 0.2.135, freenet-riverctl: init at 0.2.16
Date: Thu, 30 Jul 2026 16:24:59 +0000
Message-ID: <545671.c5133507417@nixpkgs.nixlore.dev>
In-Reply-To: <545671@nixpkgs.nixlore.dev>
References: <545671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545671#issuecomment-5133507417
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't mean delete the directory, what I mean cherry-pick from #429858 as it's a direct rename from hyphanet.

I'm trying to avoid that change in this PR, as there are a lot of unresolved issues with the rename (ex. do I rename the user that the service runs under? What about the directory path?).

I want to first determine if freenet-core belongs in nixpkgs. I can make a follow-up PR to perform the rename
