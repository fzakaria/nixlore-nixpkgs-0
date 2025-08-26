From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.langgraph
Date: Tue, 26 Aug 2025 16:43:21 +0000
Message-ID: <437081.c3224951932@nixpkgs.nixlore.dev>
In-Reply-To: <437081@nixpkgs.nixlore.dev>
References: <437081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437081#issuecomment-3224951932
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you. This broke due to a bulk update script doing the wrong thing. I filed PRs to fix all of `langchain` and `langgraph`.

Can you roll back your project dependencies for now? (For example, if you use flakes, is `flake.lock` version controlled? If so, you could revert the latest changes and get a working set of packages.)

Sorry for the inconvenience. It caught me by surprise too.
