From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.attrsets: remove deprecated names
Date: Fri, 10 Oct 2025 14:40:08 +0000
Message-ID: <450404.c3390532848@nixpkgs.nixlore.dev>
In-Reply-To: <450404@nixpkgs.nixlore.dev>
References: <450404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450404#issuecomment-3390532848
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And I prefer to remove if there was a warning, as there was in this case. Throwing means keeping the name in the module for _another_ year, and I'd prefer to shrink it after warning for as long as we have (two releases).

I'm fine adding a release note, though I share Silvan's suspicion that it's just form-filling for the sake of it, and not actually useful.
