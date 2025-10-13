From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rapidjson (march)
Date: Mon, 13 Oct 2025 07:31:19 +0000
Message-ID: <451374.c3396217575@nixpkgs.nixlore.dev>
In-Reply-To: <451374@nixpkgs.nixlore.dev>
References: <451374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451374#issuecomment-3396217575
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Build with march and mtune gcc flags

What exactly are you trying to do here. Can you share a reproducer? I suspect you'll have to disable valgrind for this kind of tuning.
