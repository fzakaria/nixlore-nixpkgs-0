From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] millennium: init at 3.6.2
Date: Sun, 16 Aug 2026 13:27:06 +0000
Message-ID: <538226.c5307665205@nixpkgs.nixlore.dev>
In-Reply-To: <538226@nixpkgs.nixlore.dev>
References: <538226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538226#issuecomment-5307665205
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably want to squash the commits into just one "init at 3.4.0" one. Also, the point about not messing with the Steam package's internals still stands. Also, to reduce the amount of messing with the Steam package's internals, can the correct `MILLENNIUM_RUNTIME_PATH` be hardcoded at build time? It should be known already.
