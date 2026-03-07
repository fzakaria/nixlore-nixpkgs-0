From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchtorrent: fix single-file torrents
Date: Sat, 07 Mar 2026 00:40:57 +0000
Message-ID: <497402.c4014997858@nixpkgs.nixlore.dev>
In-Reply-To: <497402@nixpkgs.nixlore.dev>
References: <497402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497402#issuecomment-4014997858
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that we've fixed the rqbit warnings... CI is failing because we have a few tests testing the deprecated behavior. Is there any way to fix this without simply removing the offending tests?
