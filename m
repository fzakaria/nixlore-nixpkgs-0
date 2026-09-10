From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn-berry: patch `got` dependency
Date: Thu, 10 Sep 2026 15:33:02 +0000
Message-ID: <561938.c5621242854@nixpkgs.nixlore.dev>
In-Reply-To: <561938@nixpkgs.nixlore.dev>
References: <561938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561938#issuecomment-5621242854
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While upstream has not accepted it, this change looks reasonable to me. It does not introduce new dependencies, thereby removing the need to review a binary patch, which is very good. Also, the patch is to fix a regression in yarn which is currently breaking staging-next, so I'm inclined to approve this on that basis alone, since this transitively breaks electron and every package which depends on that, which is a lot, needless to say. I'm personally fine merging it.
