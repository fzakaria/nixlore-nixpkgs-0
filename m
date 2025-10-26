From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ptcpdump: init at 0.36.0
Date: Sun, 26 Oct 2025 04:08:20 +0000
Message-ID: <454547.c3447995857@nixpkgs.nixlore.dev>
In-Reply-To: <454547@nixpkgs.nixlore.dev>
References: <454547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454547#issuecomment-3447995857
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see that there are multiple go run cases here so I suggest this. You can check #437003. There are many problems with bash statement writing. There are many if/echo abuses, covering up the original error message, not using ready-made hooks but writing complex and imperfect processes.
