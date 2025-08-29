From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix: remove subuid/subgid ranges to fix UID allocation errors
Date: Fri, 29 Aug 2025 10:48:48 +0000
Message-ID: <437903.c3236608539@nixpkgs.nixlore.dev>
In-Reply-To: <437903@nixpkgs.nixlore.dev>
References: <437903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437903#issuecomment-3236608539
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, repeating my question: 

> What's the reason to limit it to 10000 instead of the actual max?

"Magic numbers" (arbitrary values without explanation) in code are usually a code smell. And in this case, the comment doesn't appear to match the code.
