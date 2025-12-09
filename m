From: "nick-disiere" <nick-disiere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnupg: agent broken regression from 25.05 to 25.11
Date: Tue, 09 Dec 2025 15:27:32 +0000
Message-ID: <465993.c3632859998@nixpkgs.nixlore.dev>
In-Reply-To: <465993@nixpkgs.nixlore.dev>
References: <465993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465993#issuecomment-3632859998
X-GitHub-Login: nick-disiere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue, it looks like the environment.extraInit block that sets the socket isn't being honored for some reason. Manually running the export command in the block, substituting the package, works.
