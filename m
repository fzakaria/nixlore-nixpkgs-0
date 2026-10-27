From: "Novuchuu" <Novuchuu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rog control center fails to open
Date: Tue, 27 Oct 2026 18:53:07 +0000
Message-ID: <578951.c6450832486@nixpkgs.nixlore.dev>
In-Reply-To: <578951@nixpkgs.nixlore.dev>
References: <578951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578951#issuecomment-6450832486
X-GitHub-Login: Novuchuu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like asusd isn't staying up. Can you run
`journalctl -u asusd -b --no-pager` 
and send me the output? ^-^
