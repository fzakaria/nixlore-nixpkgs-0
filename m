From: "airone01" <airone01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ant: build from source
Date: Mon, 25 May 2026 21:38:03 +0000
Message-ID: <521111.c4537415888@nixpkgs.nixlore.dev>
In-Reply-To: <521111@nixpkgs.nixlore.dev>
References: <521111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521111#issuecomment-4537415888
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed above, this cannot be merged right now, other things are needed before we can fully bootstrap the whole Java stack.

Ant from source requires both JUnit4 and Hamcrest to be built from source before it can be merged.

Closing in the meantime, but keeping the branch up. I might make a full naive implementation on my fork if I have time.
