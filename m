From: "airone01" <airone01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: promote component packages to top-level params
Date: Sun, 09 Aug 2026 13:29:01 +0000
Message-ID: <549926.c5231766856@nixpkgs.nixlore.dev>
In-Reply-To: <549926@nixpkgs.nixlore.dev>
References: <549926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549926#issuecomment-5231766856
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought I could get the src from `moby.src` but no. So I added the Moby source as a function parameter instead, instead of keeping it nested like before. The function is starting to have a bunch of parameters though.
If someone has a better idea for this, I'm all ears.
