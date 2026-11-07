From: "shgew" <shgew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-paperless-exporter: init at 0.0.10
Date: Sat, 07 Nov 2026 17:09:01 +0000
Message-ID: <582477.c6710443277@nixpkgs.nixlore.dev>
In-Reply-To: <582477@nixpkgs.nixlore.dev>
References: <582477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582477#issuecomment-6710443277
X-GitHub-Login: shgew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding the Go ldflags, I would suggest removing both -s and -w, but I understand that closure size is a valid concern.

After reading about it, I'm convinced that this is a better option as well. Thank you for the review again!
