From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openroad: remove unused pcre dependency
Date: Sun, 28 Jun 2026 17:06:48 +0000
Message-ID: <536353.r4587853572@nixpkgs.nixlore.dev>
In-Reply-To: <536353@nixpkgs.nixlore.dev>
References: <536353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536353#pullrequestreview-4587853572
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am somewhat surprised seeing `pcre2` here... Is that actually required? I can not see any references to pcre in code other than their installation script, and that installation script seems on the very conservative side in setting up an environment. Besides, shouldn't this have failed before if pcre2 were actually needed?
