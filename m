From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pcre: drop
Date: Sun, 25 Oct 2026 23:27:43 +0000
Message-ID: <578893.c6404880769@nixpkgs.nixlore.dev>
In-Reply-To: <578893@nixpkgs.nixlore.dev>
References: <578893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578893#issuecomment-6404880769
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, to answer your question: Packages only get marked broken when they get entered manually into broken.yaml. ~~I think removing pcre might however already break eval of the package set.~~

Edit: That last sentence was stupid. Not running the regenerate script would break eval.
