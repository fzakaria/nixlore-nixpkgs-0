From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polar-bookshelf1: move to live src on sourceforge
Date: Mon, 22 Dec 2025 15:55:24 +0000
Message-ID: <473054.c3682668503@nixpkgs.nixlore.dev>
In-Reply-To: <473054@nixpkgs.nixlore.dev>
References: <473054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473054#issuecomment-3682668503
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I must say this makes me feel very uncomfortable. You made a lot of changes, which is very good, but if every few of them is invalid (together with https://github.com/NixOS/nixpkgs/pull/472748), while the hash has not changed so ofborg will not rebuild it, I have to checkout each of your PRs, invalidate its hash and recalculate it to prove that your changes are correct. This is extremely inefficient. Other reviewers may assume that you have rebuilt and merge them, so we will go from one wrong state to another... Could you try to avoid this?
